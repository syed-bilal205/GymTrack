# GymTrack

A personal fitness companion for a 32-week journey from 100 kg toward 75 kg. Built with React, TypeScript, Vite and Tailwind CSS.

## What it tracks

- A weekly training plan: Upper A, Lower Body, Recovery, Upper B (including bent-over barbell rows), Cardio + Core, Full Body and Rest.
- Session checklists and a workout calendar.
- Daily check-ins for steps, water, sleep and notes. Rest days count toward daily consistency.
- A consistency streak based on saved daily check-ins.
- Weight and optional waist measurements with a progress chart.
- Daily food diary with calorie and protein totals.
- A 32-week goal dashboard and adjustable daily targets.
- Soft sage, cream and lavender theme, with an optional dark theme.

## Starting targets

- Starting weight: 100 kg
- Goal weight: 75 kg
- Steps: 5,000 per day
- Water: 4 litres per day (adjust to thirst, activity and medical advice)
- Calories: 2,000 kcal/day starting estimate; adjust using weight trends, energy and recovery
- Protein: 130 g/day starting target; adjust to budget and tolerance

These are editable tracking targets, not medical prescriptions or guaranteed weight-loss milestones.

## Run locally

```bash
npm install
npm run dev
```

## Build

```bash
npm run build
```

## Data and privacy

The app saves its data in the current browser's localStorage. Data does not sync across devices or browsers and is not backed up to a server. Clearing browser storage can erase it. Export/sync and Supabase authentication are not connected yet.

A starter Supabase schema is available in `supabase/schema.sql`; it is not active in the app.
