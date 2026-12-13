# CoRide

A non-profit carpool app for students commuting to Işık University's Şile campus. Drivers post their route, time and free seats. Classmates join, and only the fuel cost is shared, split equally between everyone in the car (driver included).

**Live:** https://coride-isik.web.app (choose *Try the demo, no sign-up* to explore with sample data)

<img src="docs/demo.png" alt="CoRide demo" width="420">

Built for the Creative Thinking course by a 9-person team. I coordinated the team and built the prototype and the web app.

## Features

- **University-only accounts:** email/password sign-up restricted to `@isik.edu.tr` and `@isikun.edu.tr` addresses, with required email verification.
- **Find a ride:** to or from campus, filtered by area, with seats left and the cost per person.
- **Post a ride:** route, stops, date and time, seats (1–4), car, an optional women-only flag and a note.
- **Fair fuel split:** `distance × consumption × fuel price ÷ people in the car`. No commission and no profit.
- **Join, leave and cancel:** passengers join or leave; only the driver can cancel.
- **Legal pages:** terms of use, KVKK privacy notice, imprint and a contact / data-request form.
- **Demo mode:** sample rides kept in memory only, nothing is written to the database.
- **Installable (PWA):** web manifest and icons, so it can be added to a phone's home screen.

## Security

All business rules are enforced in `firestore.rules`, not only in the UI:

- Only signed-in users with a **verified** university email can read or create rides.
- A new ride must pass schema validation (field types, lengths, seat and consumption ranges, date/time formats) and must belong to the user creating it.
- Updates are limited to three cases: a student **adds only themselves** (never to their own ride, never above the seat count), a student **removes only themselves**, or the **driver cancels**.
- Rides can't be deleted from the client.
- Contact-form requests can be created by anyone but not read back from the app. Every other path is denied.

The Firebase web config in `index.html` is public by design. Access is controlled by the rules above.

## Tech stack

HTML, CSS and vanilla JavaScript (single page, no build step) · Firebase Authentication · Cloud Firestore (europe-west3) · Firebase Hosting

## Project structure

```
public/index.html          the whole app: UI, state, Firebase calls, demo data, legal pages
public/manifest.webmanifest, icons
firestore.rules            Firestore security rules
firebase.json, .firebaserc Firebase Hosting and Firestore config
deploy.cmd                 one-click deploy on Windows (firebase-tools via npx)
```

## Deploying

```bash
npx firebase-tools login
npx firebase-tools deploy --project <your-project-id>
```

To run your own copy, create a Firebase project, enable Email/Password sign-in and Firestore, then replace the config object in `public/index.html` and the project id in `.firebaserc`.
