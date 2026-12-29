# Team Voting & Lucky Draw

Responsive voting and lucky-draw website backed by the existing Supabase project. Intended for 200–500 voters over a two-week poll.

## Features
- Public voter page: name plus one of up to 16 active teams.
- Vote submission through the `submit-vote` Edge Function; anonymous visitors cannot read vote records.
- Admin email/password sign-in checked against the `public.admins` allow-list.
- Admin can rename/add teams, open/close voting, view private vote totals, select the winning team manually, and run one random draw from voters assigned to that team.
- The GitHub-hosted site uses a self-contained `index.html` plus `config.js`. The downloadable rebuilt ZIP includes separated `styles.css` and `app.js` sources as well.

## Existing Supabase project
Project ref: `srykkzllsybsyjaqafhm` (Mumbai). Frontend config uses only the public project URL and publishable key. Never add the service-role key, admin password, or access tokens to frontend code or GitHub. Database and Edge Functions already exist in this project; `supabase/schema.sql` is a reference baseline and should not be blindly re-run against the live database.

## Vercel deployment
Import `a7winzz/team-voting-lucky-draw` into Vercel. Choose Framework **Other**, leave the build command blank, set output directory to `.`, then deploy. Use HTTPS.

## Important limitation
The duplicate-vote guard is based on a persistent browser/device token. Clearing site data or using another device can bypass it; it is not identity verification and cannot guarantee one vote per person. Use OTP or another verified identity process if that guarantee is required. Free plan quotas and inactivity limits may apply.
