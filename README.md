# Care vAIce

A voice-first healthcare communication prototype. It helps a patient prepare a symptom note, review clinician-confirmed medication details, and set local reminders.

## Run with Docker

```sh
docker compose up --build
```

Open [http://localhost:3000](http://localhost:3000). Stop the app with `Ctrl+C`, or run `docker compose down` in another terminal.

## Run from VS Code

1. Open this project folder in VS Code.
2. Open **Terminal → New Terminal**.
3. Run:

   ```sh
   python3 -m http.server 3000
   ```

4. Open [http://localhost:3000](http://localhost:3000) in your browser. Leave the terminal running while you use the app; press `Ctrl+C` to stop it.

Use the local web address instead of opening `index.html` as a file. Browser microphone access works only when permission is allowed, and speech recognition support varies by browser.

## Deploy to Vercel

This is a static site with no build step. The simplest path is to put the project in a GitHub repository, then import that repository from Vercel:

1. In Vercel, choose **New Project** and import the GitHub repository.
2. Choose **Other** as the Framework Preset.
3. Leave the Build Command blank and use `.` as the Output Directory (the project root).
4. Deploy. Vercel will provide a public URL; later pushes to the connected repository can deploy automatically.

Keep the repository public for the hackathon review. Do not add personal health information, real patient photos, passwords, or API secrets to the demo or repository.

The app has no server-side service and needs no API keys. Browser speech recognition depends on the browser and microphone permissions. Prescription image recognition, translation, live pharmacy prices, and clinician messaging are demo-only/not connected; do not use real patient information or treat the prototype as medical advice.

## Demo path

1. Enter a demo profile to open the app.
2. Dictate or type a symptom note, review it, then save it to History.
3. Add clinician-confirmed medicine details and choose a reminder time.
4. Visit Price comparison to see clearly labeled sample prices.
5. Open Reminders to edit, snooze, or remove a reminder.

All data is stored only in this browser's local storage. The demo profile should use fictional details.
