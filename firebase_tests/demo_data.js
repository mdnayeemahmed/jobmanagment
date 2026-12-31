// Sample jobs, applications and an interview, shared by seed.js (local) and setup_live.js (live project).
const { getFirestore, Timestamp, FieldValue } = require('firebase-admin/firestore');

const HOUR = 3600 * 1000;
const DAY = 24;
const at = (hours) => Timestamp.fromMillis(Date.now() + hours * HOUR);

// title, company, city, category, type, lowest and highest salary, vacancies, deadline in hours, status,
// description, requirements, qualification, experience
const jobs = [
  ['Flutter Developer', 'Riverstone Labs', 'Dhaka', 'engineering', 'full_time', 60000, 90000, 2, 4 * DAY, 'published',
    'Build and improve our customer app for Android and iOS together with two other mobile developers.',
    'Good knowledge of Dart and Flutter\nExperience with REST APIs or Firebase\nClean, tested code', 'BSc in Computer Science or equivalent', '1-3 years'],
  ['UI/UX Designer', 'Pixel Harbor', 'Dhaka', 'design', 'contract', 40000, 65000, 1, 30, 'published',
    'Design simple, friendly screens for a new banking product, from first sketch to final handover.',
    'A portfolio of mobile work\nFigma\nExperience with user interviews', 'Degree or diploma in design', '2 years'],
  ['Backend Engineer', 'Cloudline Systems', 'Dhaka', 'engineering', 'remote', 90000, 140000, 2, 16 * DAY, 'published',
    'Design and run the services behind our delivery platform. The whole team works remotely.',
    'Node.js, Go or Java\nPostgreSQL\nGood written English', 'BSc in Computer Science or equivalent', '3-5 years'],
  ['Accounts Executive', 'Delta Traders', 'Chattogram', 'finance', 'full_time', 30000, 42000, 1, 10 * DAY, 'published',
    'Keep daily accounts, prepare VAT returns and support the yearly audit.',
    'Good Excel skills\nKnowledge of local VAT and tax rules', 'BBA or MBA in Accounting', '1-2 years'],
  ['Digital Marketing Intern', 'Brightleaf Media', 'Sylhet', 'marketing', 'internship', 10000, 15000, 3, 5 * DAY, 'published',
    'Help plan and publish social media campaigns, and learn how to measure them.',
    'Good writing in Bangla and English\nInterest in photo and video editing', 'Student or recent graduate', 'None'],
  ['Sales Representative', 'Greenfield Foods', 'Khulna', 'sales', 'full_time', 25000, 38000, 5, 12 * DAY, 'published',
    'Visit shops in your area, take orders and build lasting customer relationships.',
    'Motorcycle licence\nFriendly and organised', 'HSC or above', '1 year'],
  ['HR Officer', 'Northgate Textiles', 'Gazipur', 'human_resources', 'full_time', 35000, 50000, 1, 8 * DAY, 'published',
    'Look after recruitment, attendance and employee records for a team of 400 people.',
    'Knowledge of labour law\nClear communication', 'MBA in Human Resource Management', '2-4 years'],
  ['English Teacher', 'Lakeside School', 'Rajshahi', 'education', 'part_time', 18000, 25000, 2, 20 * DAY, 'published',
    'Teach English to classes 6 to 8, three days a week.',
    'Patience and a clear speaking voice\nComfortable with digital teaching tools', 'BA or MA in English', '1 year'],
  ['Staff Nurse', 'Sunrise Care Hospital', 'Dhaka', 'healthcare', 'full_time', 32000, 45000, 4, 14 * DAY, 'published',
    'Care for patients on the general ward in rotating shifts.',
    'Valid nursing licence\nReady to work night shifts', 'Diploma or BSc in Nursing', '1-3 years'],
  ['Product Designer', 'Riverstone Labs', 'Dhaka', 'design', 'full_time', 70000, 100000, 1, -2 * DAY, 'closed',
    'Lead the design of our customer app.',
    'A strong portfolio\nExperience with design systems', 'Degree in design or equivalent', '3 years'],
  ['Data Analyst', 'Cloudline Systems', 'Dhaka', 'engineering', 'full_time', 55000, 80000, 1, 25 * DAY, 'draft',
    'Turn delivery data into clear reports for the operations team.',
    'SQL\nExperience with dashboards', 'BSc in Statistics or similar', '1-3 years'],
].map((row, i) => [`demo${i + 1}`, ...row]);

// job, status, hours since applying, cover letter
const applications = [
  ['demo1', 'interview_scheduled', 60, 'I have built three Flutter apps with Firebase and would love to join your mobile team.'],
  ['demo2', 'shortlisted', 48, 'My portfolio includes two finance apps. I enjoy turning complex steps into simple screens.'],
  ['demo3', 'under_review', 30, 'I have worked with Node.js and PostgreSQL for the last year.'],
  ['demo7', 'submitted', 5, ''],
  ['demo6', 'rejected', 70, 'I am interested in learning sales.'],
  ['demo10', 'selected', 71, 'I would be happy to bring my mobile design experience to your team.'],
];

const seekerProfile = {
  phone: '+880 1700-000000',
  qualifications: ['BSc in Computer Science'],
  skills: ['Flutter', 'Dart', 'Firebase', 'Figma', 'REST APIs'],
  experience: ['Junior Mobile Developer, 2 years'],
  certifications: ['Associate Android Developer'],
};

// Must match JobModel.keywordsFor in the app.
function keywords(...texts) {
  const out = new Set();
  for (const w of texts.join(' ').toLowerCase().split(/[^\p{L}\p{M}\p{N}+#]+/u)) {
    for (let n = 2; n <= Math.min(w.length, 15); n++) out.add(w.slice(0, n));
  }
  return [...out].slice(0, 300);
}

/** A small, valid one-page PDF. */
function samplePdf(lines) {
  const safe = (t) => t.replace(/[^\x20-\x7e]/g, '?').replace(/[\\()]/g, '\\$&');
  const text = `BT /F1 14 Tf 60 780 Td 22 TL ${lines.map((l) => `(${safe(l)}) Tj T*`).join(' ')} ET`;
  const objects = [
    '<< /Type /Catalog /Pages 2 0 R >>',
    '<< /Type /Pages /Kids [3 0 R] /Count 1 >>',
    '<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] /Resources << /Font << /F1 5 0 R >> >> /Contents 4 0 R >>',
    `<< /Length ${text.length} >>\nstream\n${text}\nendstream`,
    '<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>',
  ];
  let pdf = '%PDF-1.4\n';
  const offsets = objects.map((body, i) => {
    const start = pdf.length;
    pdf += `${i + 1} 0 obj\n${body}\nendobj\n`;
    return start;
  });
  const table = pdf.length;
  pdf += `xref\n0 6\n0000000000 65535 f \n${offsets.map((o) => `${String(o).padStart(10, '0')} 00000 n \n`).join('')}`;
  pdf += `trailer\n<< /Size 6 /Root 1 0 R >>\nstartxref\n${table}\n%%EOF\n`;
  return Buffer.from(pdf, 'latin1');
}

const resumeId = (uid) => `demo_${uid}`;

/** Creates missing profiles. An existing profile keeps its details. */
async function ensureProfile({ uid, name, email, admin }) {
  const ref = getFirestore().doc(`users/${uid}`);
  const role = admin ? 'admin' : 'job_seeker';
  if ((await ref.get()).exists) return ref.update({ role });
  return ref.set({
    name, email, role, phone: '', profileImage: '', qualifications: [], skills: [], experience: [],
    certifications: [], ...(admin ? {} : seekerProfile), createdAt: FieldValue.serverTimestamp(),
  });
}

/** Writes all sample data in one step. Running it again resets the sample data only. */
async function addDemoData({ admin, seeker }) {
  const db = getFirestore();
  const batch = db.batch();
  for (const [id, title, company, location, category, jobType, salaryMin, salaryMax, vacancies, deadline, status,
    description, requirements, qualifications, experience] of jobs) {
    batch.set(db.doc(`jobs/${id}`), {
      title, company, location, locationKey: location.toLowerCase(), category, jobType, salaryMin, salaryMax,
      vacancies, status, description, requirements, qualifications, experience, postedBy: admin.uid,
      openingDate: at(-3 * DAY), deadline: at(deadline), keywords: keywords(title, company, category, location),
      createdAt: FieldValue.serverTimestamp(), updatedAt: FieldValue.serverTimestamp(),
    });
  }

  const pdf = samplePdf([seeker.name, seeker.email, '', 'Mobile developer', '', 'Skills: ' + seekerProfile.skills.join(', '),
    'Experience: ' + seekerProfile.experience[0], 'Education: ' + seekerProfile.qualifications[0], '', 'Sample CV']);
  const part = { data: pdf, count: 1 };
  const fileName = 'Sample CV.pdf';
  const storagePath = `resume_files/${seeker.uid}/files/${resumeId(seeker.uid)}_v1.pdf`;
  batch.set(db.doc(`${storagePath}/parts/0`), part);
  batch.set(db.doc(`resumes/${resumeId(seeker.uid)}`), {
    userId: seeker.uid, fileName, storagePath, version: 1, sizeBytes: pdf.length,
    uploadedAt: FieldValue.serverTimestamp(),
  });

  for (const [jobId, status, hoursAgo, coverLetter] of applications) {
    const [, title, company] = jobs.find(([id]) => id === jobId);
    const id = `${jobId}_${seeker.uid}`;
    batch.set(db.doc(`application_cvs/${id}/parts/0`), part);
    batch.set(db.doc(`applications/${id}`), {
      jobId, userId: seeker.uid, postedBy: admin.uid, jobTitle: title, company, coverLetter, status,
      applicant: { name: seeker.name, email: seeker.email, ...seekerProfile },
      cvPath: `application_cvs/${id}`, cvFileName: fileName, cvVersion: 1,
      appliedAt: at(-hoursAgo), updatedAt: FieldValue.serverTimestamp(),
    });
    if (status === 'interview_scheduled') {
      batch.set(db.doc(`interviews/${id}`), {
        applicationId: id, jobId, userId: seeker.uid, postedBy: admin.uid, jobTitle: title, company,
        scheduledAt: at(6 * DAY), location: 'Level 5, Banani, Dhaka', meetingLink: '',
        instructions: 'Please bring your laptop and be ready to show one of your apps.', status: 'scheduled',
        updatedAt: FieldValue.serverTimestamp(),
      });
    }
  }
  for (const jobId of ['demo4', 'demo5']) {
    batch.set(db.doc(`savedJobs/${seeker.uid}_${jobId}`), {
      userId: seeker.uid, jobId, reminderEnabled: true, savedAt: FieldValue.serverTimestamp(),
    });
  }
  await batch.commit();
  return `${jobs.length} jobs, ${applications.length} applications, 1 interview, 2 saved jobs and 1 CV`;
}

/** Deletes the sample jobs and everything attached to them. Accounts stay. */
async function removeDemoData() {
  const db = getFirestore();
  for (const [jobId] of jobs) {
    for (const { ref } of (await db.collection('applications').where('jobId', '==', jobId).get()).docs) {
      await db.recursiveDelete(db.doc(`application_cvs/${ref.id}`));
      await db.doc(`interviews/${ref.id}`).delete();
      await ref.delete();
    }
    for (const { ref } of (await db.collection('savedJobs').where('jobId', '==', jobId).get()).docs) await ref.delete();
    await db.doc(`jobs/${jobId}`).delete();
  }
  for (const resume of (await db.collection('resumes').where('fileName', '==', 'Sample CV.pdf').get()).docs) {
    if (resume.id !== resumeId(resume.data().userId)) continue;
    await db.recursiveDelete(db.doc(resume.data().storagePath));
    await resume.ref.delete();
  }
}

module.exports = { ensureProfile, addDemoData, removeDemoData };
