# Prima Mitra Pools

Premium, mobile-first landing page for a swimming-pool contractor and maintenance business.

## Stack
- Static HTML, CSS, and JavaScript (no build step)
- Supabase REST API for consultation leads
- Cloudflare Pages for hosting and automatic GitHub deployments

## Deploy to Cloudflare Pages
1. Open **Workers & Pages** in Cloudflare and choose **Create application → Pages → Connect to Git**.
2. Connect GitHub account `Kreatifwira` and select `prima`.
3. Use production branch `main`.
4. Leave the build command empty.
5. Set the build output directory to `/` (repository root; if the UI rejects this, use `.`).
6. Deploy. Cloudflare will publish subsequent commits automatically.

Cloudflare's Git integration creates preview deployments for branches and pull requests. The Cloudflare Pages project itself has not been created or connected from this repository yet.

## Supabase
The contact form sends inserts to `public.leads` through the Supabase REST API using the publishable key in `index.html`. The key is intended for public client-side use; the table has RLS enabled and only permits anonymous INSERT requests. Public SELECT is not granted.

Schema reference: [supabase/leads-schema.sql](supabase/leads-schema.sql).

## Before launch
- Replace the generic WhatsApp link/contact copy with the official business WhatsApp number and actual service coverage.
- Replace inspiration photos with verified Prima Mitra Pools project photos and remove the inspiration disclaimer once real portfolio images are added.
- Add the final domain and update SEO/social metadata.
