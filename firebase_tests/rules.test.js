// Run with:  firebase emulators:exec --only firestore "node --test firebase_tests/rules.test.js"
// Clears the emulator data.
const { readFileSync } = require('node:fs');
const { join } = require('node:path');
const { before, after, beforeEach, test } = require('node:test');
const { initializeTestEnvironment, assertFails, assertSucceeds } = require('@firebase/rules-unit-testing');
const {
  doc, setDoc, getDoc, updateDoc, deleteDoc, serverTimestamp, Timestamp, collection, query, where,
  orderBy, limit, getDocs, writeBatch, setLogLevel, Bytes,
} = require('firebase/firestore');

const HOUR = 3600 * 1000;
const at = (ms) => Timestamp.fromMillis(Date.now() + ms);
const root = join(__dirname, '..');
let env;

const claims = {
  seeker: { email: 'seeker@example.com', email_verified: true },
  other: { email: 'other@example.com', email_verified: true },
  unverified: { email: 'unverified@example.com', email_verified: false },
  tester: { email: 'tester@example.com', email_verified: false, testAccount: true },
  admin: { email: 'admin@example.com', email_verified: true, admin: true },
  rival: { email: 'rival@example.com', email_verified: true, admin: true },
};
const db = (u) => env.authenticatedContext(u, claims[u]).firestore();
const part = (size, o = {}) => ({ data: Bytes.fromUint8Array(new Uint8Array(size)), count: 1, ...o });

const job = (o = {}) => ({
  title: 'Flutter Developer', company: 'Acme', description: 'Build apps', requirements: '', qualifications: '',
  experience: '', salaryMin: 100, salaryMax: 200, location: 'Dhaka', locationKey: 'dhaka',
  category: 'engineering', jobType: 'full_time', vacancies: 1, openingDate: at(-HOUR), deadline: at(24 * HOUR),
  status: 'published', postedBy: 'admin', keywords: ['flutter'], createdAt: serverTimestamp(),
  updatedAt: serverTimestamp(), ...o,
});
const application = (jobId, u, o = {}) => ({
  jobId, userId: u, postedBy: 'admin', jobTitle: 'Flutter Developer', company: 'Acme',
  applicant: { name: 'Sam', email: claims[u].email }, coverLetter: '',
  cvPath: `application_cvs/${jobId}_${u}`, cvFileName: 'cv.pdf', cvVersion: 1, status: 'submitted',
  appliedAt: serverTimestamp(), updatedAt: serverTimestamp(), ...o,
});
const interview = (id, o = {}) => ({
  applicationId: id, jobId: 'open', userId: 'seeker', postedBy: 'admin', jobTitle: 'Flutter Developer',
  company: 'Acme', scheduledAt: at(48 * HOUR), location: 'HQ', meetingLink: '', instructions: '',
  status: 'scheduled', updatedAt: serverTimestamp(), ...o,
});
const profile = (u, o = {}) => ({
  name: 'Sam', email: claims[u].email, role: 'job_seeker', createdAt: serverTimestamp(), ...o,
});
const apply = (u, jobId = 'open', o = {}) =>
  setDoc(doc(db(u), `applications/${jobId}_${u}`), application(jobId, u, o));

before(async () => {
  setLogLevel('silent');
  env = await initializeTestEnvironment({
    projectId: require('./project_id'),
    firestore: { host: '127.0.0.1', port: 8080, rules: readFileSync(join(root, 'firestore.rules'), 'utf8') },
  });
});
after(() => env.cleanup());
beforeEach(async () => {
  await env.clearFirestore();
  await env.withSecurityRulesDisabled(async (ctx) => {
    const s = ctx.firestore();
    // Everyone already has a CV copy in place, so each test isolates its own rule.
    const cvs = ['open', 'expired', 'draft', 'closed', 'future', 'missing'].flatMap((id) =>
      Object.keys(claims).map((u) => setDoc(doc(s, `application_cvs/${id}_${u}/parts/0`), part(3))));
    await Promise.all([
      ...cvs,
      setDoc(doc(s, 'jobs/open'), job()),
      setDoc(doc(s, 'jobs/expired'), job({ openingDate: at(-48 * HOUR), deadline: at(-HOUR) })),
      setDoc(doc(s, 'jobs/draft'), job({ status: 'draft' })),
      setDoc(doc(s, 'jobs/closed'), job({ status: 'closed' })),
      setDoc(doc(s, 'jobs/future'), job({ openingDate: at(HOUR) })),
    ]);
  });
});

test('users: sign-up creates only a job seeker; role cannot be self-assigned', async () => {
  await assertFails(setDoc(doc(db('seeker'), 'users/seeker'), profile('seeker', { role: 'admin' })));
  await assertFails(setDoc(doc(db('seeker'), 'users/other'), profile('seeker')));
  await assertSucceeds(setDoc(doc(db('seeker'), 'users/seeker'), profile('seeker')));
  await assertFails(updateDoc(doc(db('seeker'), 'users/seeker'), { role: 'admin' }));
  await assertSucceeds(updateDoc(doc(db('seeker'), 'users/seeker'), { skills: ['Dart'] }));
  await assertSucceeds(updateDoc(doc(db('seeker'), 'users/seeker'), { profileImage: 'data:image/jpeg;base64,AAAA' }));
  await assertFails(updateDoc(doc(db('seeker'), 'users/seeker'), { profileImage: 'https://example.com/track.png' }));
  await assertFails(updateDoc(doc(db('seeker'), 'users/seeker'), { profileImage: 'data:image/jpeg;base64,' + 'A'.repeat(350000) }));
  await assertFails(getDoc(doc(db('other'), 'users/seeker')));
  await assertFails(getDoc(doc(env.unauthenticatedContext().firestore(), 'users/seeker')));
});

test('jobs: only the posting admin writes; drafts stay private', async () => {
  await assertFails(setDoc(doc(db('seeker'), 'jobs/x'), job({ postedBy: 'seeker' })));
  await assertSucceeds(setDoc(doc(db('admin'), 'jobs/x'), job()));
  await assertFails(setDoc(doc(db('admin'), 'jobs/y'), job({ deadline: at(-2 * HOUR) })));
  await assertFails(updateDoc(doc(db('rival'), 'jobs/open'), { status: 'closed', updatedAt: serverTimestamp() }));
  await assertSucceeds(updateDoc(doc(db('admin'), 'jobs/open'), { status: 'closed', updatedAt: serverTimestamp() }));
  await assertFails(getDoc(doc(db('seeker'), 'jobs/draft')));
  await assertSucceeds(getDoc(doc(db('admin'), 'jobs/draft')));
  await assertSucceeds(getDoc(doc(db('seeker'), 'jobs/closed')));
});

test('jobs: seekers list published jobs only', async () => {
  const jobs = collection(db('seeker'), 'jobs');
  await assertFails(getDocs(query(jobs, limit(5))));
  const snap = await assertSucceeds(getDocs(query(jobs, where('status', '==', 'published'),
    where('deadline', '>', Timestamp.now()), orderBy('deadline'), limit(5))));
  if (snap.size !== 2) throw new Error(`expected 2 unexpired jobs, got ${snap.size}`);
});

test('applications: exactly one, only while the job is open', async () => {
  const before = await assertSucceeds(getDoc(doc(db('seeker'), 'applications/open_seeker')));
  if (before.exists()) throw new Error('should not exist yet');
  await assertSucceeds(apply('seeker'));
  await assertFails(apply('seeker'));
  for (const id of ['expired', 'draft', 'closed', 'future', 'missing']) await assertFails(apply('other', id));
  await assertFails(setDoc(doc(db('other'), 'applications/second_id'), application('open', 'other')));
});

test('applications: forged fields, unverified users and admins are rejected', async () => {
  await assertFails(apply('unverified'));
  await assertSucceeds(apply('tester'));
  await assertFails(apply('other', 'open', { status: 'selected' }));
  await assertFails(apply('other', 'open', { userId: 'seeker' }));
  await assertFails(apply('other', 'open', { postedBy: 'rival' }));
  await assertFails(apply('other', 'open', { cvPath: 'application_cvs/open_seeker' }));
  await assertFails(apply('other', 'open', { appliedAt: at(-HOUR) }));
  await assertFails(apply('other', 'open', { applicant: { name: 'X', email: 'fake@example.com' } }));
  await assertFails(apply('admin'));
});

test('applications: status is admin-only and visible to the right people', async () => {
  await assertSucceeds(apply('seeker'));
  const path = 'applications/open_seeker';
  const change = { status: 'shortlisted', updatedAt: serverTimestamp() };
  await assertFails(updateDoc(doc(db('seeker'), path), change));
  await assertFails(updateDoc(doc(db('rival'), path), change));
  await assertFails(updateDoc(doc(db('admin'), path), { ...change, cvPath: 'x' }));
  await assertFails(updateDoc(doc(db('admin'), path), { ...change, status: 'hired' }));
  await assertSucceeds(updateDoc(doc(db('admin'), path), change));
  await assertSucceeds(getDoc(doc(db('seeker'), path)));
  await assertFails(getDoc(doc(db('other'), path)));
  await assertFails(getDoc(doc(db('rival'), path)));
  await assertFails(deleteDoc(doc(db('seeker'), path)));
});

test('interviews: posting admin schedules, applicant reads', async () => {
  await assertSucceeds(apply('seeker'));
  const id = 'open_seeker';
  await assertSucceeds(getDoc(doc(db('seeker'), `interviews/${id}`)));
  await assertFails(setDoc(doc(db('seeker'), `interviews/${id}`), interview(id)));
  await assertFails(setDoc(doc(db('rival'), `interviews/${id}`), interview(id, { postedBy: 'rival' })));
  await assertFails(setDoc(doc(db('admin'), `interviews/${id}`), interview(id, { location: '' })));
  const a = db('admin');
  const batch = writeBatch(a);
  batch.set(doc(a, `interviews/${id}`), interview(id));
  batch.update(doc(a, `applications/${id}`), { status: 'interview_scheduled', updatedAt: serverTimestamp() });
  await assertSucceeds(batch.commit());
  await assertSucceeds(getDoc(doc(db('seeker'), `interviews/${id}`)));
  await assertFails(getDoc(doc(db('other'), `interviews/${id}`)));
});

test('savedJobs and resumes belong to their owner', async () => {
  const saved = { userId: 'seeker', jobId: 'open', reminderEnabled: true, savedAt: serverTimestamp() };
  await assertSucceeds(setDoc(doc(db('seeker'), 'savedJobs/seeker_open'), saved));
  await assertFails(setDoc(doc(db('other'), 'savedJobs/seeker_open'), saved));
  await assertFails(getDoc(doc(db('other'), 'savedJobs/seeker_open')));
  await assertSucceeds(updateDoc(doc(db('seeker'), 'savedJobs/seeker_open'), { reminderEnabled: false }));
  await assertSucceeds(deleteDoc(doc(db('seeker'), 'savedJobs/seeker_open')));
  const cv = {
    userId: 'seeker', fileName: 'cv.pdf', storagePath: 'resume_files/seeker/files/r1_v1.pdf', version: 1, sizeBytes: 10,
    uploadedAt: serverTimestamp(),
  };
  await assertFails(setDoc(doc(db('seeker'), 'resumes/r1'), { ...cv, sizeBytes: 6 * 1024 * 1024 }));
  await assertSucceeds(setDoc(doc(db('seeker'), 'resumes/r1'), cv));
  await assertFails(getDoc(doc(db('admin'), 'resumes/r1')));
  await assertFails(getDoc(doc(db('other'), 'resumes/r1')));
});

test('files: CV library is private with type and size limits', async () => {
  const file = 'resume_files/seeker/files/r1_v1.pdf/parts';
  await assertSucceeds(setDoc(doc(db('seeker'), `${file}/0`), part(640 * 1024, { count: 2 })));
  await assertSucceeds(setDoc(doc(db('seeker'), `${file}/1`), part(3, { count: 2 })));
  await assertFails(setDoc(doc(db('seeker'), `${file}/2`), part(3, { count: 2 })));
  await assertFails(setDoc(doc(db('seeker'), `${file}/8`), part(3, { count: 9 })));
  await assertFails(setDoc(doc(db('seeker'), 'resume_files/seeker/files/r2_v1.pdf/parts/0'), part(640 * 1024 + 1)));
  await assertFails(setDoc(doc(db('seeker'), 'resume_files/seeker/files/r2_v1.exe/parts/0'), part(3)));
  await assertFails(setDoc(doc(db('other'), 'resume_files/seeker/files/r3_v1.pdf/parts/0'), part(3)));
  await assertSucceeds(getDocs(collection(db('seeker'), file)));
  await assertFails(getDocs(collection(db('other'), file)));
  await assertFails(getDocs(collection(db('admin'), file)));
  await assertSucceeds(deleteDoc(doc(db('seeker'), `${file}/0`)));
});

test('files: the largest CV and its details are saved in one step', async () => {
  const s = db('seeker');
  const batch = writeBatch(s);
  for (let i = 0; i < 8; i++) {
    batch.set(doc(s, `resume_files/seeker/files/r1_v1.pdf/parts/${i}`), part(640 * 1024, { count: 8 }));
  }
  batch.set(doc(s, 'resumes/r1'), {
    userId: 'seeker', fileName: 'cv.pdf', storagePath: 'resume_files/seeker/files/r1_v1.pdf', version: 1,
    sizeBytes: 5 * 1024 * 1024, uploadedAt: serverTimestamp(),
  });
  await assertSucceeds(batch.commit());
});

test('files: submitted CV is frozen and readable only by applicant and posting admin', async () => {
  const file = 'application_cvs/open_seeker/parts';
  await assertFails(setDoc(doc(db('other'), `${file}/0`), part(3)));
  await assertSucceeds(deleteDoc(doc(db('seeker'), `${file}/0`)));
  await assertFails(apply('seeker'));
  await assertSucceeds(setDoc(doc(db('seeker'), `${file}/0`), part(3)));
  await assertSucceeds(apply('seeker'));
  await assertFails(setDoc(doc(db('seeker'), `${file}/0`), part(4)));
  await assertFails(deleteDoc(doc(db('seeker'), `${file}/0`)));
  await assertSucceeds(getDocs(collection(db('seeker'), file)));
  await assertSucceeds(getDocs(collection(db('admin'), file)));
  await assertFails(getDocs(collection(db('rival'), file)));
  await assertFails(getDocs(collection(db('other'), file)));
});
