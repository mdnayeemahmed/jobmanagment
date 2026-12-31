# Job Management

A recruitment app for Android and iOS with two roles. Job seekers find jobs, save them, apply with a CV and
follow their applications. Administrators publish jobs, review applicants and schedule interviews.
The interface is available in English and Bangla.

## Features

| Job seeker | Administrator |
|---|---|
| Register, verify email, sign in, reset password | Dashboard with live totals |
| Search and filter jobs, page by page | Create, edit, publish, close and archive jobs |
| Save jobs and get deadline reminders | Review applicants and open the submitted CV |
| Manage a versioned CV library (PDF or DOCX, up to 5 MB) | Move applications through each status |
| Apply once per job, before the deadline | Schedule, reschedule and cancel interviews |
| Track statuses and interviews | Recruitment reports |

## Demo video

[Watch the full tour on iPhone](docs/demo/job-management-tour.mp4) (2 min 25 s, recorded on the iPhone 17 simulator with test
data). It shows the job seeker first and then the administrator, including Bangla and dark mode.

## Screenshots

<img src="docs/screenshots/sign-in.jpg" width="200" alt="Sign in">
<img src="docs/screenshots/jobs.jpg" width="200" alt="Job list">
<img src="docs/screenshots/job-details.jpg" width="200" alt="Job details">
<img src="docs/screenshots/application.jpg" width="200" alt="Application progress">
<img src="docs/screenshots/profile.jpg" width="200" alt="Profile">
<img src="docs/screenshots/dashboard.jpg" width="200" alt="Admin dashboard">
<img src="docs/screenshots/manage-jobs.jpg" width="200" alt="Manage jobs">
<img src="docs/screenshots/applicant.jpg" width="200" alt="Applicant details">
<img src="docs/screenshots/bangla-dark.jpg" width="200" alt="Job list in Bangla, dark mode">

## Technology

Flutter, BLoC, GetIt, GoRouter, Equatable, dartz, Freezed, Firebase Authentication, Cloud Firestore
and `flutter_local_notifications`.

## Set up

You need Flutter (Dart 3.14.3 or newer), and for the Firebase steps Node.js, Java 21 or newer and the
[Firebase CLI](https://firebase.google.com/docs/cli). Running on an iPhone or its simulator also needs a Mac with Xcode.

```bash
flutter pub get
```

The app is connected to the Firebase project `jobmanagement-4e25f`. `flutter run` uses that live project.

### Run on a phone

Connect the phone and turn on developer mode. An iPhone also needs your Apple developer team selected in
`ios/Runner.xcworkspace` under **Signing & Capabilities**. Then run:

```bash
flutter run --release
```

### Prepare the live project (once)

Everything works on the free Spark plan; no billing account is needed.

1. In the Firebase console, turn on **Authentication > Email/Password** and create the **Cloud Firestore** database
   with the ID `(default)` in production mode. Its location cannot be changed later.
2. Deploy the security rules and indexes. This replaces any rules already in the project:

   ```bash
   firebase deploy --only firestore --project jobmanagement-4e25f
   ```

3. In the Firebase console, open **Project settings > Service accounts** and choose **Generate new private key**.
   Keep the file outside the project and never share it: it gives full access to the data.
4. Create an administrator, a job seeker and sample data. The command asks for the key file, the e-mail addresses and
   the passwords:

   ```bash
   npm --prefix firebase_tests install
   ```

   ```bash
   npm --prefix firebase_tests run setup-live
   ```

   Running it again resets the sample data. Before real users join, delete the sample data:

   ```bash
   npm --prefix firebase_tests run setup-live -- --remove
   ```

To make another registered account an administrator, run this. That person must sign in again.

```bash
GOOGLE_APPLICATION_CREDENTIALS=/safe/path/key.json npm --prefix firebase_tests run grant-admin -- person@company.com
```

The rules let an account with the `testAccount` claim apply for jobs without a verified email. Use it only for testing and
remove it before real users join.

Before publishing to the stores, change the application ID from `com.example.jobmanagment` to your own on both
platforms and run `flutterfire configure` again.

### Run with test data

The local emulators hold demo accounts and jobs, and leave the live project untouched.

1. Start the emulators and leave them running:

   ```bash
   firebase emulators:start --only auth,firestore --project jobmanagement-4e25f
   ```

2. In a second terminal, add the demo data. The sign-in details are at the top of `firebase_tests/seed.js`.

   ```bash
   npm --prefix firebase_tests install
   ```

   ```bash
   npm --prefix firebase_tests run seed
   ```

3. Start the app on a simulator or emulator:

   ```bash
   flutter run --dart-define=USE_EMULATOR=true
   ```

   On a physical device, also pass your computer's network address:

   ```bash
   flutter run --dart-define=USE_EMULATOR=true --dart-define=EMULATOR_HOST=192.168.1.10
   ```

New accounts must verify their email. The Auth emulator sends no mail; it prints the verification link in its terminal.

## Project structure

```
lib/
  main.dart, app.dart, firebase_options.dart, injection_container.dart
  core/       errors, routes, services, theme, localization, utils, widgets
  features/   authentication, jobs, applications, cv_management,
              saved_jobs, notifications, profile, admin
  l10n/       English and Bangla texts
```

Every feature has the same three layers:

- **domain**: entities, repository contracts and use cases. No Firebase code.
- **data**: Firebase data sources, models and repository implementations.
- **presentation**: BLoCs, pages and widgets.

Data sources throw, repositories turn errors into a typed `Failure`, and pages show a localized message.

After changing a Freezed class, regenerate the code:

```bash
dart run build_runner build
```

After changing `lib/l10n/*.arb`, regenerate the texts:

```bash
flutter gen-l10n
```

## Checks

```bash
flutter analyze
```

```bash
flutter test
```

With the emulators running, test the security rules (this clears the demo data, so run the seed step again
afterwards):

```bash
npm --prefix firebase_tests test
```

## More documentation

- [Database and role permissions](docs/DATABASE.md)
- [Reminder behaviour](docs/REMINDERS.md)
- [Test results and known limitations](docs/TESTING.md)
