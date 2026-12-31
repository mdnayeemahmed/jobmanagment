// The project ID the app uses. Emulator data is kept per project ID, so the scripts here use the same one.
const { readFileSync } = require('node:fs');
const { join } = require('node:path');

const options = readFileSync(join(__dirname, '../lib/firebase_options.dart'), 'utf8');
module.exports = options.match(/projectId: '([^']+)'/)[1];
