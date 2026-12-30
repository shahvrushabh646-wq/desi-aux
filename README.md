# DESI AUX

A premium Indian party DJ web app starter built with React, TypeScript and Vite.

## Features in this starter

- Responsive DJ-style interface
- Party setup and playlist suggestions
- Music discovery/search UI
- DJ playback controls and queue UI
- Favourites and local playlist support
- Supabase schema starter

## Run locally

1. Extract the project folder.
2. Open the folder in a terminal.
3. Install dependencies:

   ```bash
   npm install
   ```

4. Start the development server:

   ```bash
   npm run dev
   ```

5. Open the local URL printed by Vite (usually `http://localhost:5173`).

## Music and credentials

Local audio playback can use files imported by the user. A licensed commercial music provider is required for catalog-wide streaming. Configure any future service credentials using `.env` based on `.env.example`; never commit secrets.

## Deployment

The project is structured for deployment on Vercel. Connect the GitHub repository and use the Vite build settings (`npm run build`, output directory `dist`).

## Status

Starter project documentation. Confirm the app build and provider integrations in your environment before production use.