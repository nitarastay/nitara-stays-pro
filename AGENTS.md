# Architecture rules
- Keep official external profile URLs in `src/data/site-links.ts` so all site links use the same destinations.
- Vercel uses SPA `rewrites` and Hostinger uses `public/.htaccess` so real files are served first and deep links like /admin fall back to index.html.
- Display only source-verified five-star Google reviews; keep review selection separate from its homepage presentation so unverified or lower-rated entries cannot appear.
- Keep owner-supplied guest reviews in a separate selected dataset, preserve provenance, and do not label them Google-verified or attach unverified ratings or dates.
- Site images live in `public/media` and are referenced via `src/data/site-media.ts` as relative paths so any host serves them without external origins.
- Keep uploaded property photography in the shared media list so About and Gallery use identical optimized assets.
- Bookings, admin-added reviews and photos live in Lovable Cloud; built-in reviews/photos stay in code and are removed via `hidden_items`, merged in `src/lib/site-content.ts`, so static content and admin edits share one display path. Public reads of `hidden_items` are limited to nonempty review, gallery, and room markers to expose only supported hiding metadata.
- Admin access is granted only by a database trigger for the confirmed owner email into `user_roles`; never check admin status client-side alone.
- Booking notifications use a wa.me click-to-chat link (no WhatsApp API), so the guest must press send.
