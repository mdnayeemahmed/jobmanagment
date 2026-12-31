// Grants the admin role to an existing account on a REAL project (trusted machine only).
//   GOOGLE_APPLICATION_CREDENTIALS=/safe/path/key.json npm run grant-admin -- person@company.com
const { initializeApp, applicationDefault } = require('firebase-admin/app');
const { getAuth } = require('firebase-admin/auth');
const { getFirestore } = require('firebase-admin/firestore');

(async () => {
  const email = process.argv[2];
  if (!email) throw new Error('Usage: npm run grant-admin -- <email>');
  initializeApp({ credential: applicationDefault() });
  const user = await getAuth().getUserByEmail(email);
  await getAuth().setCustomUserClaims(user.uid, { ...user.customClaims, admin: true });
  await getFirestore().doc(`users/${user.uid}`).set({ role: 'admin' }, { merge: true });
  await getAuth().revokeRefreshTokens(user.uid);
  console.log(`${email} is now an admin. They must sign in again.`);
})().catch((e) => { console.error(e.message); process.exit(1); });
