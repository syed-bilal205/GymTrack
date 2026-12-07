# GymTrack

A personal gym consistency and workout tracker built with React, TypeScript, Vite and Tailwind CSS.

## Features
- Dashboard with weekly attendance and workout summary
- Workout templates: Upper A, Lower A, Upper B and Lower B
- Live workout logger with sets, reps, weight and completion tracking
- Monthly workout calendar
- Body-weight and waist check-ins with progress chart
- Daily calories and protein diary
- Editable goals and light/dark theme

## Run locally

```bash
npm install
npm run dev
```

## Build

```bash
npm run build
```

The app currently saves data in browser localStorage. A Supabase schema is included in `supabase/schema.sql` for the next integration step. Workout templates are editable starter templates; adjust them to match your confirmed training split.

## Deploy to Netlify
- Build command: `npm run build`
- Publish directory: `dist`
