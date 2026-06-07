# PDFTim — Complete Setup Guide

## ✅ What's Already Done
- `index.html` — Full app with auth, payments, ads, all tools working

---

## STEP 1: Supabase Setup (15 mins)

1. Go to https://supabase.com → New Project
2. Name it `pdftim` → choose region → create
3. Go to **SQL Editor** → paste contents of `supabase-setup.sql` → Run
4. Go to **Settings → API** → copy:
   - Project URL (looks like: https://xxxx.supabase.co)
   - anon/public key (long string)
5. Open `index.html` → find `CONFIG` at top → replace:
   ```js
   supabaseUrl: 'https://YOUR_PROJECT.supabase.co',  ← paste your URL
   supabaseKey: 'YOUR_ANON_KEY',                      ← paste your key
   ```

### Enable Google Login (optional):
1. Supabase → Authentication → Providers → Google → Enable
2. Go to https://console.cloud.google.com → Create OAuth credentials
3. Paste Client ID + Secret into Supabase
4. Add your domain to authorized redirect URIs

---

## STEP 2: Razorpay Setup (1-2 days for KYC)

1. Go to https://razorpay.com → Create account
2. Complete KYC (PAN, bank account)
3. Dashboard → Settings → API Keys → Generate Key
4. Copy **Key ID** → paste into `CONFIG`:
   ```js
   razorpayKey: 'rzp_live_XXXXXXXX',   // use rzp_test_... for testing first!
   ```

### Create Subscription Plan:
1. Razorpay Dashboard → Subscriptions → Plans → Create Plan
   - Name: PDFTim Pro
   - Amount: 199 (₹)
   - Currency: INR
   - Period: Monthly
2. Copy the Plan ID → paste into `CONFIG`:
   ```js
   razorpayPlanId: 'plan_XXXXXXXXXX',
   ```

### For simple one-time payment (easier to start):
Replace in startRazorpay():
```js
// Remove subscription_id line
// Just use amount: CONFIG.priceMonthly
```

---

## STEP 3: Google AdSense Setup

1. Go to https://adsense.google.com → Create account
2. Add your website domain
3. Wait for approval (1-14 days)
4. Get your Publisher ID (ca-pub-XXXXXXXX)
5. In `index.html` replace ALL occurrences of:
   `ca-pub-XXXXXXXXXXXXXXXX` → your real publisher ID
   `1234567890` → your Ad Unit IDs (create in AdSense → Ads → By ad unit)

---

## STEP 4: Google Analytics Setup (5 mins)

1. Go to https://analytics.google.com → Create account
2. Add property → Web → enter your domain
3. Copy Measurement ID (G-XXXXXXXXXX)
4. In `index.html` replace: `G-XXXXXXXXXX` → your real ID

---

## STEP 5: GitHub + Vercel Deploy

```bash
# In your pdftim folder:
git init
git add .
git commit -m "PDFTim v1 launch"
git remote add origin https://github.com/YOURUSERNAME/pdftim.git
git push -u origin main
```

Then:
1. vercel.com → Import project → select pdftim repo → Deploy
2. Settings → Domains → add your domain
3. In Cloudflare → DNS → add CNAME pointing to cname.vercel-dns.com

---

## STEP 6: After Deploy — Supabase Auth URLs

1. Supabase → Authentication → URL Configuration
2. Site URL: `https://yourdomain.com`
3. Redirect URLs: `https://yourdomain.com/*`

---

## Revenue Timeline

| Month | Goal |
|-------|------|
| 1 | Launch, get first 100 users free |
| 2 | First ₹199 Pro subscribers (target 10 = ₹1,990) |
| 3 | SEO pages live, AdSense earning ~₹500-2000/mo |
| 6 | 100 Pro users = ₹19,900/month |

---

## Quick Test Checklist
- [ ] Open index.html in browser
- [ ] Merge PDF works (upload 2 PDFs → merge → download)
- [ ] Signup form shows
- [ ] Login form shows
- [ ] Pricing modal shows
- [ ] Razorpay opens (needs key)
- [ ] Google login works (needs Supabase)
