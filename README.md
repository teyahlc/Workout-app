# Repstack: setup

A workout tracker hosted on Netlify, with your data saved in Supabase. You can use the **same Supabase project as My money**. It only adds one new table, and the same login works for both apps.

## 1. Supabase (2 minutes)

1. Open your Supabase project and go to **SQL Editor**, then **New query**.
2. Paste in everything from `supabase.sql` and click **Run**. This creates a `repstack_data` table. Its security rules mean each login can only see its own data.

## 2. config.js

Open `config.js` and paste in the same two values you used for My money (Project Settings → API, or the **Connect** button):

```js
SUPABASE_URL: 'https://abcdefgh.supabase.co',
SUPABASE_KEY: 'sb_publishable_…'
```

Use the **publishable** key, not the secret one. Check that nothing stray got added to the start of the key when you pasted it.

## 3. Netlify

- **Quickest:** drag the whole `repstack` folder onto https://app.netlify.com/drop
- **Or with GitHub:** push the folder to a new repo (e.g. `TeyahC/repstack`) and choose *Add new site → Import from Git* in Netlify. There's no build command, and the publish directory is `.`

## 4. Supabase redirect URL

Go to Supabase → **Authentication → URL Configuration**. Under **Redirect URLs**, add your new Netlify address (e.g. `https://repstack-teyah.netlify.app`). Leave the Site URL pointing at My money. Password-reset emails then come back to the right app.

## 5. Sign in

Open the site and sign in with your existing account. You only need **Create account** if you're using a different Supabase project. If you turned off new sign-ups for My money, your existing login still works.

## 6. Put it on your phone

Open the site in Safari (iPhone) or Chrome (Android). Choose **Share → Add to Home Screen** (or **Install app**). It then opens full screen like a normal app.

## Good to know

- **Level-up rule:** the default is "every set hits 8 → +1 kg" or "any set hits 12 → +2 kg". You can change it in Settings, or give one exercise its own rule in Plan.
- **Workouts in progress** are saved as you go. If you close the app mid-workout, it picks up where you left off, even on another device.
- **Backups:** Settings → Download backup saves a file of everything.
