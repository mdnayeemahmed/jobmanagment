// Fills the LOCAL emulators with demo accounts and data. It never contacts the live project.
process.env.FIRESTORE_EMULATOR_HOST = '127.0.0.1:8080';
process.env.FIREBASE_AUTH_EMULATOR_HOST = '127.0.0.1:9099';
const { initializeApp } = require('firebase-admin/app');
const { getAuth } = require('firebase-admin/auth');
const { ensureProfile, addDemoData } = require('./demo_data');

const projectId = require('./project_id');
initializeApp({ projectId });

// Emulator-only test accounts.
const admin = { uid: 'demoAdmin', email: 'admin@example.com', password: 'Admin#12345', name: 'Demo Admin', admin: true };
const seeker = { uid: 'demoSeeker', email: 'seeker@example.com', password: 'Seeker#12345', name: 'Demo Seeker' };

(async () => {
  // Start from an empty emulator database, so leftovers from the rules tests disappear.
  await fetch(
    `http://${process.env.FIRESTORE_EMULATOR_HOST}/emulator/v1/projects/${projectId}/databases/(default)/documents`,
    { method: 'DELETE' },
  );
  for (const p of [admin, seeker]) {
    await getAuth().deleteUser(p.uid).catch(() => {});
    await getAuth().createUser({ uid: p.uid, email: p.email, password: p.password, emailVerified: true, displayName: p.name });
    if (p.admin) await getAuth().setCustomUserClaims(p.uid, { admin: true });
    await ensureProfile(p);
  }
  console.log(`Added 2 accounts, ${await addDemoData({ admin, seeker })} to the emulators.`);
})().catch((e) => { console.error(e.message); process.exit(1); });
