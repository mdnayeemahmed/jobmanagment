// Creates an administrator, a job seeker and sample data in the LIVE project.
//   npm run setup-live                 asks for the key file, e-mail addresses and passwords
//   npm run setup-live -- --admin=a@company.com --user=b@company.com
//                                      fills in the e-mail addresses
//   npm run setup-live -- --remove     deletes the sample data again; accounts stay
const { existsSync, readFileSync } = require('node:fs');
const readline = require('node:readline');
const { initializeApp, cert } = require('firebase-admin/app');
const { getAuth } = require('firebase-admin/auth');
const { ensureProfile, addDemoData, removeDemoData } = require('./demo_data');
const projectId = require('./project_id');

const terminal = Boolean(process.stdin.isTTY);
const rl = readline.createInterface({ input: process.stdin, output: process.stdout, terminal });
const lines = [];
const waiting = [];
let hidden = false;
let closed = false;
rl.on('line', (line) => (waiting.length ? waiting.shift()(line) : lines.push(line)));
rl.on('SIGINT', () => { console.log('\nStopped. Nothing more was changed.'); process.exit(1); });
rl.on('close', () => {
  closed = true;
  if (waiting.length) { console.error('\nStopped before the end. Run the command again.'); process.exit(1); }
});
const write = rl._writeToOutput?.bind(rl);
// While a password is typed, only the question itself is drawn.
if (write) {
  rl._writeToOutput = (text) => {
    if (!hidden) write(text);
    else if (text.startsWith(rl.getPrompt())) write(rl.getPrompt());
  };
}

async function ask(question, { secret = false } = {}) {
  // As the prompt, the question is drawn again when the window changes size.
  rl.setPrompt(question);
  hidden = secret;
  if (closed) process.stdout.write(question);
  else rl.prompt();
  if (closed && !lines.length) throw new Error('There was no answer.');
  const answer = lines.length ? lines.shift() : await new Promise((resolve) => waiting.push(resolve));
  hidden = false;
  if (secret || !terminal) process.stdout.write('\n');
  return secret ? answer : answer.trim();
}

function connect(path) {
  // With the emulator variables set, everything stays local and no key is needed.
  if (process.env.FIRESTORE_EMULATOR_HOST && process.env.FIREBASE_AUTH_EMULATOR_HOST) return initializeApp({ projectId });
  // Accept a path dragged into the terminal: quotes and escaped spaces.
  const file = path.replace(/^['"]|['"]$/g, '').replace(/\\ /g, ' ');
  if (!existsSync(file)) throw new Error(`There is no file at "${file}".`);
  const key = JSON.parse(readFileSync(file, 'utf8'));
  if (key.project_id !== projectId) throw new Error(`This key belongs to "${key.project_id}", but the app uses "${projectId}".`);
  return initializeApp({ credential: cert(key), projectId });
}

const option = (name) => process.argv.find((a) => a.startsWith(`--${name}=`))?.split('=')[1] ?? '';

async function account(label, admin, given) {
  const auth = getAuth();
  if (given) console.log(`\n${label}: ${given}`);
  const email = (given || (await ask(`${label} e-mail: `))).toLowerCase();
  let user = await auth.getUserByEmail(email).catch((e) => {
    if (e.code === 'auth/user-not-found') return null;
    throw e;
  });
  if (user) {
    console.log('  This account already exists. Its password stays the same.');
    if (!admin && user.customClaims?.admin) throw new Error('An administrator cannot be the job seeker. Use another e-mail address.');
    // Accounts added in the Firebase console start unverified, and the app asks for a verified address.
    if (!user.emailVerified) await auth.updateUser(user.uid, { emailVerified: true });
  } else {
    const name = given ? label : (await ask(`${label} name: `)) || label;
    let password = '';
    while (password.length < 6) password = await ask(`${label} password (at least 6 characters, not shown): `, { secret: true });
    user = await auth.createUser({ email, password, displayName: name, emailVerified: true });
  }
  if (admin && !user.customClaims?.admin) {
    await auth.setCustomUserClaims(user.uid, { ...user.customClaims, admin: true });
    await auth.revokeRefreshTokens(user.uid);
  }
  const person = { uid: user.uid, email, name: user.displayName || label, admin };
  await ensureProfile(person);
  return person;
}

(async () => {
  const local = process.env.FIRESTORE_EMULATOR_HOST && process.env.FIREBASE_AUTH_EMULATOR_HOST;
  console.log(`Project: ${projectId}${local ? ' (local emulators)' : ' (LIVE)'}`);
  connect(local ? '' : process.env.GOOGLE_APPLICATION_CREDENTIALS || (await ask('Private key file (drag it here): ')));

  if (process.argv.includes('--remove')) {
    const answer = await ask('Delete the sample jobs and every application to them? This cannot be undone. Type yes: ');
    if (answer !== 'yes') return console.log('Nothing was deleted.');
    await removeDemoData();
    return console.log('The sample data is deleted. The accounts are still there.');
  }

  const admin = await account('Administrator', true, option('admin'));
  const seeker = await account('Job seeker', false, option('user'));
  console.log(`\nDone. Added ${await addDemoData({ admin, seeker })}.`);
  console.log('Sign in to the app with the e-mail addresses and passwords you just entered.');
})()
  .catch((e) => { console.error(`\nCould not finish: ${e.message}`); process.exitCode = 1; })
  .finally(() => rl.close());
