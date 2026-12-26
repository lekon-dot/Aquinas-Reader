# Aquinas Reader
- One static file, `index.html`, served by GitHub Pages. No build step.
- Book text is gzip+base64 JSON in `<script id="d">`. Do not print or hand-edit that line.
- Sign-in and sync use Supabase (tables `places`, `notes`, row level security). Only the publishable key belongs in the page.
- Saved remarks are matched by page key (book|part|question|number|title). Keep keys unchanged.
