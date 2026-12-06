# Modul 13 - Firebase

A Flutter mobile app that creates user documents in Cloud Firestore and shows
them in real time with `StreamBuilder`.

## Firebase setup

The Android app is configured with FlutterFire. The generated Firebase files
are part of this project so another checkout can use the same Firebase app.
To connect a different Firebase project, rerun `flutterfire configure` and
select Android.

1. Create a Firebase project and enable **Cloud Firestore** in the Firebase
   Console.
2. Install the Firebase CLI and FlutterFire CLI, then sign in to Firebase:

   ```sh
   npm install -g firebase-tools
   firebase login
   dart pub global activate flutterfire_cli
   ```

3. From this directory, run:

   ```sh
   flutterfire configure --platforms=android
   ```

   Select your Firebase project. This generates `lib/firebase_options.dart` and
   registers this app with Firebase. If you also use iOS, include `ios` in the
   platform list and configure it on a Mac.
4. In Firestore, create the database and set rules that allow this coursework
   app to read and create documents in the `users` collection. Do not use open
   rules for a production app.
5. Run on an Android emulator or Android device (the assignment requires a
   mobile device; do not run this Firebase task on web):

   ```sh
   flutter pub get
   flutter run
   ```

## App behavior

- `UsersController.streamUsers()` listens to `users` in Firestore.
- `UsersController.createUsers()` adds a document with `name`, `description`,
  and `createdAt` fields.
- `UsersController.updateUsers()` edits a user's name and description.
- `UsersController.deleteUsers()` deletes a user after confirmation.
- The plus button opens a validated form. A successful save appears in the
  list from the Firestore stream.

Firestore rules are in `firestore.rules`. Deploy them with
`firebase deploy --only firestore:rules` after logging in with the Firebase CLI.
These coursework rules allow public reads, creates, updates, and deletes in the
`users` collection. Do not use them for real or sensitive data.
