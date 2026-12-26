# Aquinas Reader

Read the Summa Theologica (split into question, objections, answer and replies) and the Summa Contra Gentiles, keep your own remarks, and sync your place between devices.

## Put it online
1. Settings → Pages → Deploy from a branch → `main`, `/ (root)`.
2. In Supabase → Authentication → URL Configuration, set **Site URL** and **Redirect URLs** to your Pages address.
3. Open the app, create an account, confirm by email, sign in.

## Files
- `index.html`: the whole app, including the text of both books
- `supabase/schema.sql`: the database setup (already applied to the `aquinas-reader` project)
- `CLAUDE.md`: notes for Claude Code
