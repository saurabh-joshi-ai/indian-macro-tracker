# My Indian Macro Tracker

A lightweight, mobile-friendly Indian food macro tracker. Static website hosted on GitHub Pages, with optional cross-device sync through Supabase.

## What's included
- Indian food starter database (eggs, chicken, fish, paneer, tofu, soya, sprouts, mushrooms, vegetables, dairy, nuts, seeds and common Indian staples).
- Daily totals for calories, total carbs, net carbs, protein, fat and fibre.
- Editable daily targets. Defaults: 50 g net carbs, 110 g protein and 28 g fibre. Fat and calories are intentionally unset.
- Breakfast, lunch, evening snack and dinner logging.
- Custom food entry and CSV export.
- Supabase email sign-in and cloud sync.

## Updating an existing repository
Replace `index.html`, `supabase-schema.sql` and `README.md` in the repository root with the new files (same names). Then, from the repository folder:

```bash
git pull
git add index.html supabase-schema.sql README.md
git commit -m "Fix script crash, add table grants"
git push
```

Then run the whole of `supabase-schema.sql` again in the Supabase **SQL Editor**. It is safe to re-run and keeps your data. Wait a few minutes for GitHub Pages to redeploy and hard-refresh the page.

## Troubleshooting
- **Old page still showing:** hard-refresh (Ctrl+Shift+R, or Cmd+Shift+R on Mac), or open the URL in a private window.
- **"permission denied for table":** run `supabase-schema.sql` again.
- **Sign-in link opens localhost or the wrong page:** check section 4.
- **No sign-in email:** check spam. Supabase's built-in email allows only a few messages per hour.
- **Sign-in or saving fails after a long break:** check in the Supabase dashboard whether the free project has been paused.

## 1. Create the cloud database (free tier)
1. Create a project at https://supabase.com/.
2. Open **SQL Editor** in the Supabase dashboard.
3. Open `supabase-schema.sql` from this folder, copy all its contents into a new SQL query, and click **Run**.
4. In Supabase, open **Project Settings → API** (or **Data API**) and copy the Project URL and the publishable/anon key. These are intended for browser clients. Never put a service-role/secret key in this app.

## 2. Configure the app
1. Open `index.html` in a text editor.
2. Find:
   ```js
   const SUPABASE_URL = "...";
   const SUPABASE_ANON_KEY = "...";
   ```
3. Paste your Supabase Project URL and publishable/anon key between the quotes.
4. Save the file.

## 3. Publish on GitHub Pages
1. Create a new GitHub repository, for example `indian-macro-tracker`.
2. Upload `index.html` and `supabase-schema.sql` (README is useful too).
3. In the repository, open **Settings → Pages**.
4. Under **Build and deployment**, select **Deploy from a branch**.
5. Select branch `main`, folder `/ (root)`, and save.
6. Wait for GitHub Pages to publish. Your site will appear at `https://YOUR-USERNAME.github.io/indian-macro-tracker/`.

## 4. Configure Supabase email redirect
1. In Supabase, open **Authentication → URL Configuration**.
2. Set **Site URL** to your GitHub Pages URL.
3. Add that same URL to **Redirect URLs**. Include the trailing slash if your site uses one.
4. Sign in from your app using the email link.

## 5. Use it on phone and laptop
Open the same GitHub Pages URL on both devices and sign in using the same email. Entries are stored in Supabase and load by selected date.

## Important limitations in this starter version
- Daily food logs, custom foods and macro targets sync across devices after Supabase is configured and you sign in. The built-in food list is shared because it ships with the app.
- The app starts in local-preview mode before Supabase credentials are configured.
- Food nutrition values are estimates. Recipes, brands, raw/cooked weights and preparation methods change values. Verify packaged foods using their labels.
- This is a tracking tool, not medical nutrition advice. Confirm calorie/protein targets with your dietitian, especially before following a restrictive low-carb diet.

## Security notes
- The app uses the Supabase browser client with a publishable/anon key. This key is not a password; Row Level Security policies in `supabase-schema.sql` ensure users can access only their own food logs.
- Do not add a Supabase service-role key to `index.html`.
- Keep your GitHub repository public only if you are comfortable with the source code being visible. The database entries remain protected by Supabase authentication and RLS.
