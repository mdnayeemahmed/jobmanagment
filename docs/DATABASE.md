# Database and role permissions

The rules in `firestore.rules` are the authority. The app repeats the same checks only to give
quick, friendly feedback.

## Roles

An administrator is a user with the custom claim `admin: true`, which only the Firebase Admin SDK can set.
The `role` field in `users` is for display and grants nothing. Everyone else is a job seeker.

| Data | Job seeker | Administrator |
|---|---|---|
| `users` | Own profile; cannot change role or email | Own profile |
| `jobs` | Published jobs; can still open a closed job by link | Create; edit own jobs; nobody can delete |
| `applications` | Create once per job; read own | Read and change the status for own jobs |
| `resumes` | Full control of own CVs | No access |
| `savedJobs` | Full control of own | No access |
| `interviews` | Read own | Create and change for own jobs |

An application is accepted only if the email is verified (or the account carries the
`testAccount` claim, which only the project owner can set), the job is published and open, the deadline has not passed
by server time, and the user has not applied before.

## Collections

| Document | Fields |
|---|---|
| `users/{uid}` | name, email, phone, role, profileImage, qualifications[], skills[], experience[], certifications[], createdAt, updatedAt |
| `jobs/{jobId}` | title, company, description, requirements, qualifications, experience, salaryMin, salaryMax, location, locationKey, category, jobType, vacancies, openingDate, deadline, status, postedBy, keywords[], createdAt, updatedAt |
| `applications/{jobId}_{uid}` | jobId, userId, postedBy, jobTitle, company, applicant{}, coverLetter, cvPath, cvFileName, cvVersion, status, appliedAt, updatedAt |
| `resumes/{resumeId}` | userId, fileName, storagePath, version, sizeBytes, uploadedAt |
| `savedJobs/{uid}_{jobId}` | userId, jobId, reminderEnabled, savedAt |
| `interviews/{applicationId}` | applicationId, jobId, userId, postedBy, jobTitle, company, scheduledAt, location, meetingLink, instructions, status, updatedAt |

- Job status: `draft`, `published`, `closed`, `archived`
- Job type: `full_time`, `part_time`, `contract`, `internship`, `remote`
- Application status: `submitted`, `under_review`, `shortlisted`, `interview_scheduled`, `selected`, `rejected`
- Interview status: `scheduled`, `cancelled`

The application ID is built from the job and the user, so a second application cannot exist.

## Files

Files are kept in Firestore, because Firebase Storage needs a paid plan. A Firestore document holds at most 1 MB, so a
CV is split into up to 8 parts of 640 KB. A CV and its details are saved in one step, so a broken upload leaves
nothing behind.

| Path | Who can read | Limits |
|---|---|---|
| `users/{uid}`, field `profileImage` | Owner | Photo, reduced to 320 pixels |
| `resume_files/{uid}/files/{file}/parts/{0-7}` | Owner | PDF or DOCX, 5 MB |
| `application_cvs/{applicationId}/parts/{0-7}` | Applicant and the job's administrator | 5 MB |

Each part has the fields `data` and `count`.

Applying stores a copy of the CV. The copy is locked once the application exists, so later changes to the CV library
do not alter what the employer received.

## Search

Firestore has no full-text search. Each job stores lowercase word beginnings in `keywords`. The first search word uses
the index; further words are matched on the device within the loaded pages. Location matches the full place name.
Lists load 15 items at a time. The required composite indexes are in `firestore.indexes.json`.

## Free plan limits

The Spark plan includes 1 GB of Firestore data, 50,000 document reads and 20,000 writes a day. Every application adds
its own copy of the CV, so 1 GB holds about 200 files of 5 MB, or about 5,000 of 200 KB. When a limit is reached,
Firestore refuses requests and the app says so. The daily limits reset every day; the data limit does not.
