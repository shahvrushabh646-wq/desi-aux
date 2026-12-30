# DESI AUX — Your Party. Your Music. Your DJ.

A responsive, browser-based Indian party DJ workspace built with React, TypeScript and Vite.

## Run the app

1. Install **Node.js 20 LTS or newer** from https://nodejs.org/.
2. Extract the ZIP file.
3. Open the extracted `desi-aux` folder in VS Code (or a terminal).
4. Run:

   ```bash
   npm install
   npm run dev
   ```

5. Open the local URL printed by Vite (usually `http://localhost:5173`).

To create a production build:

```bash
npm run build
npm run preview
```

## Features included

- Responsive dark DJ booth interface for desktop and mobile.
- Party setup wizard: occasion, languages, mood, duration, era and clean-mode preference.
- Rule-based party-set suggestions from a clearly labelled sample metadata catalogue.
- Search and language filters.
- Import multiple audio files from your device (browser-supported MP3, WAV, M4A, OGG, etc.).
- Real playback for imported local audio using the browser audio engine.
- Play/pause, seek, next, previous, queue and Auto DJ advance for imported audio.
- Favourites, queue and playlist-name persistence in browser local storage.
- No account required and no paid AI API required for the rule-based features.

## Important music and licensing notes

The bundled song list is **sample metadata only**. It is not a licensed music catalogue and does not contain or stream commercial songs. Sample entries are inspiration/search metadata and cannot be played in the app.

To play music, use **Import music** and select audio files you own or are licensed to use. The files are played locally in your browser; they are not uploaded to a server. Browser object URLs are session-only, so re-import local audio after refreshing the page. The queue/favourites may remember metadata, but local file audio URLs cannot survive a browser refresh.

There is no general free API that legally provides unrestricted streaming of every Bollywood, Punjabi or other commercial song. Do not scrape, download, rip, or redistribute copyrighted tracks. A public production streaming integration would require an authorized provider and compliance with its playback rules.

## Data and privacy

- Guest preferences, favourites, queue metadata and playlist names are stored in this browser's local storage.
- Imported audio remains local to the browser session.
- No backend, account system, analytics service or third-party music provider is connected by default.
- `supabase/schema.sql` is an optional starting point only; Supabase is not required to run this app.

## Deploy to Vercel

1. Push this folder to a GitHub repository.
2. In Vercel, import that repository.
3. Use build command `npm run build` and output directory `dist`.
4. No environment variables are required for the local-first version.

## Project structure

```text
src/
  App.tsx       Main application and interactions
  main.tsx      React entry point
  styles.css    Responsive visual design
supabase/
  schema.sql    Optional database schema starter
```
