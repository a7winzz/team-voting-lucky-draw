# Team Voting & Lucky Draw

Responsive static voting portal backed by the existing Supabase project. Designed for 200–500 voters and a two-week poll.

## Features
- Public vote form: name + one of up to 16 teams.
- Server-side vote submission through `submit-vote`; private vote records are not exposed to anonymous users.
- Admin email/password sign-in with an explicit `public.admins` allow-list.
- Admin team management, open/close voting, private vote totals, manual winning-team selection, and a one-time random draw among voters for that team.

## Files
`index.html`, `styles.css`, `config.js`, `config.example.js`, `app.js`, `supabase/schema.sql`, and the two Edge Function sources under `supabase/functions/`.

## Supabase
Project ref: `srykkzllsybsyjaqafhm` (Mumbai). The frontend config contains only the public project URL and publishable key. Never put the service-role key or admin password in frontend code or GitHub. The existing database and functions are already provisioned; `supabase/schema.sql` is a reference baseline, not an instruction to re-run against the live project.

## Hosting
Import this repository into Vercel as a static site: Framework **Other**, build command blank, output directory `.`. No build step is required. Use HTTPS.

## Important limitation
The duplicate-vote guard uses a persistent browser/device token. It prevents repeat submissions from the same browser profile, but clearing site data or changing devices can bypass it. It is not identity verification or a guarantee of one vote per person. Use OTP/verified identity if that guarantee is required. Free-tier quotas and inactivity policies may apply.
