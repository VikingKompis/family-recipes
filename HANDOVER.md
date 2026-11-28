# Handover: Family Recipes, Erik FM, GymKompis

Three apps share this public repo and its GitHub Pages site (https://vikingkompis.github.io/family-recipes/). Read this first in any new session; rewrite it at the end.

_Last updated: 28 Nov 2026

## Family Recipes (`/`)
- **What it is:** the family recipe book as an installable phone app (PWA). Moose chef mascot in a Swedish apron.
- **Data:** `recipes.json`, 185 recipes: 85 family cookbook, 77 Charlé Visser, 16 Mom's cookbook (Kook en Geniet), 7 made with Claude. Fields: title, category, ingredients, steps, tips, proTips, serves, time, art/artSvg, source.
- **Rules:** metric only. Every recipe has family tips and a professional finish. Mom's recipes keep her own names, otherwise "Mom's …". Charlé's recipes are rewritten in our own words with attribution, in their own "Charlé's kitchen" tab, not mixed into our categories. No link-outs: full recipes only.
- **Navigation:** category tiles open their own page (no endless scroll).
- **Parked idea:** a "kitchen with the kids" add-on.

## Erik FM (`/radio`)
- **What it is:** personal radio + live TV app for Mac and phone. Home screen: Radio or TV.
- **Radio:** SA (Jacaranda, KFM, 702), UK (BBC Radio 1/2/3, BBC Berkshire, Classic FM, Magic), Sveriges Radio, The Breeze NZ (Ronan Keating).
- **TV:** category tiles first, then channels. World news (direct streams, no YouTube), UK, Sweden incl. Nyheter på lätt svenska, SA (SABC News, WildEarth), food, films & series, sport. Uses hls.js; channels that are off air are hidden.
- **Rules:** nothing horse-related, no music TV channels. Erik wants to be able to add stations himself.
- **Latest:** 7 Nov removed Whiplash Cinema (programming suspended).

## GymKompis (`/gym`, unlisted)
- **What it is:** gym/exercise session builder for Erik's accountability group, plus (new) a personal 100-day challenge tracker for Erik.
- **Session builder:** modules, equipment, calorie estimate, timer, "how to" links, saved sessions, WhatsApp share. Unchanged.
- **100-day challenge (branch `challenge-100`, not yet on main):** starts Tue 1 Dec 2026, runs 100 days. Weekly plan in `CH_WEEK`: Mon/Thu 4x4 (pm), Tue/Thu/Sat 5 km run (am, Sat included), Mon/Fri 5 km walk (am), Wed and Sun 10 km walk. Heavy kettlebell Tue pm, full-body kettlebell Sat pm (logged as done, the builder does the detail).
- **4x4:** pick one of six machines, press start, four 4-minute hard intervals with 3-minute recovery, beeps between. Afterwards a log screen takes average HR, watts (if the machine reports them) and speed or pace per interval.
- **Comparison:** first vs latest per machine (watts, HR), 5 km run time and HR, 10 km and 5 km walk time, body weight, completion rate.
- **Data:** `S.challenge` in localStorage, synced to Supabase when Erik is signed in (magic link, Settings). Export/Restore backup is still a single JSON file (includes saved sessions and kit).
- **Sync:** Supabase project `gymkompis` (Europe, free plan). Table `gymkompis_data` with row-level security per user; schema in `gym/supabase.sql` (already run). Auth site URL and redirect set to the GymKompis page. Project URL and publishable key are set in `gym/index.html`. Not yet tested end to end with a real magic link.
- **Parked:** day-by-day history view; weekly weigh-in reminder.
- **Open:** Saturday's run and Sunday's walk distances are set in the plan; confirm before day 1.

## How to deploy
Push to `main`; GitHub Pages serves it within a minute or two. Each app has its own `sw.js`: bump its cache version on every change, or phones keep the old version.

## Next steps
1. GymKompis: test the challenge flow on a real phone (4x4 timer, log save, comparison, backup export and restore), then merge `challenge-100` to main and bump sw.js if anything else changes.
2. GymKompis: test sign-in and sync with the magic link on a phone; check data appears in both devices.
3. Erik FM: re-check TV streams monthly; drop dead ones.
4. Recipes: add new recipes as Erik drops them in chat.
