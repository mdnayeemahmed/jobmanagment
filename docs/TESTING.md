# Test results and known limitations

Results from 31 December 2026.

## Automated checks

| Check | Result |
|---|---|
| Static analysis (`lib`, `test`) | No issues |
| Unit, BLoC and widget tests | 71 of 71 passed |
| Firestore rules tests (local emulators) | 11 of 11 passed |
| Android debug build (arm64) | Builds |
| iOS debug build (simulator) | Builds |

## Checked by hand

The app was run in a browser at phone size against the local emulators, in light and dark mode and in English and
Bangla. Not every screen was checked in every combination.

- **Job seeker:** sign in and out, job list, search and filters, job details, save a job, change the photo, upload, replace
  and delete a CV, apply, follow
  the application, see the scheduled interview, profile and reminder settings pages.
- **Administrator:** sign in, dashboard totals, publish a job, applicant list and details, download the submitted CV,
  change a status, schedule an interview, reports.

The full tour was also run on the iPhone 17 simulator (iOS 26.4) against the local emulators. It covers both roles, from
applying for a job to scheduling the interview, and turning reminders on. See the
[demo video](demo/job-management-tour.mp4).

On the live Firebase project, the rules are deployed, all 20 indexes are ready, and signed-out requests for jobs, users,
applications and CVs were refused.

## Performance

Optimized browser build on a Mac, job list scrolled for 20 seconds (746 frames): the median frame took 2.5 ms of work
and 99% took 14.1 ms or less. The limit for 60 frames per second is 16.7 ms; 2 frames went over it. These figures do
not replace a measurement on a phone.

## Not tested yet

- A physical iPhone, and a full check on a physical Android phone.
- Reminder delivery, opening the app from a reminder, and denying the notification permission have automated tests or
  code only.
- Using the app from start to finish on the live Firebase project, including the verification and password reset emails.
- Rescheduling and cancelling an interview on screen.

## Known limitations

- No push messages. A status or interview change appears the next time the app opens or refreshes.
- Search matches the beginning of words, not the middle, and does not correct spelling.
- The first administrator is created with a script, not in the app.
- Files share the free database space of 1 GB. See `docs/DATABASE.md`.
