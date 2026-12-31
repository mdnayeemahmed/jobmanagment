# Reminder behaviour

Reminders are scheduled on the device with `flutter_local_notifications`. There are no push messages, so nothing is
sent when an administrator changes something while the app is closed. The change is picked up the next time it opens.

| Reminder | When | Opens |
|---|---|---|
| Saved job deadline | 72 hours, 24 hours and 1 hour before | The job |
| Interview | 24 hours and 30 minutes before | The application |

- **Off by default.** The user turns reminders on in Profile > Reminders. Permission is requested then, not at launch.
- **Future only.** A reminder whose time has already passed is skipped.
- **No duplicates.** Each reminder has a stable ID made from the user, the type and the item, so scheduling it again
  replaces it.
- **Deadline reminders are cancelled** when the job is unsaved, applied to, closed, or its reminder is turned off.
- **Interview reminders** follow the latest interview time and are cancelled with the interview.
- **All reminders are cancelled** when reminders are turned off or the user signs out.
- **Kept up to date.** The schedule is compared with Firestore at launch, when the app returns to the foreground and
  after each relevant change. This also covers time zone and language changes. If the data cannot be read, existing
  reminders stay in place.
- **Opening a reminder** checks the session first, including when the app was closed. A reminder that belongs to
  another account is not opened.
- **Permission denied.** Reminders stay off and the page explains how to allow them in system settings.
- **Exact timing on Android.** Without the exact alarm permission, reminders still arrive but may be a little late.
- **Limit.** iOS allows 64 pending notifications per app, so the 60 soonest are scheduled.
