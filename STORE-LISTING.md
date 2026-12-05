# AnReceipt: store listing and review answers

Copy these into App Store Connect and Google Play Console.

## Basics
- **App name:** AnReceipt (if taken: "AnReceipt: Receipt Rewards")
- **Subtitle (iOS, 30 chars):** Points for every receipt
- **Short description (Play, 80 chars):** Snap your grocery and drugstore receipts and earn points for rewards.
- **Category:** Shopping (secondary: Lifestyle)
- **Bundle ID / package:** com.anrewax.anreceipt
- **Support URL:** https://anreceipt.pages.dev
- **Marketing URL:** https://anreceipt.pages.dev
- **Privacy Policy URL:** https://anreceipt.pages.dev/privacy
- **Terms of Use:** https://anreceipt.pages.dev/terms
- **Contact email:** privacy@anrepay.com
- **Price:** Free. No in-app purchases. No ads.

## Description
Get points for the receipts you already get.

AnReceipt turns your everyday shopping into rewards. Take a photo of your receipt from the supermarket, drugstore or convenience store. AnReceipt reads it in seconds and adds points to your account.

- Scan any printed receipt from a registered store
- Get bonus points when you buy promo products
- Finish weekly challenges for extra points
- Invite friends: you get 50 points, they get 25
- Trade points for mobile load, grocery vouchers and e-wallet transfers
- Personal details on receipts are never kept, and photos are deleted right after they're read
- No ads and no tracking. Delete your account any time in the app

Made in the Philippines by ANREWAX Digital Services OPC.

**Keywords (iOS, 100 chars):** receipt,rewards,points,grocery,cashback,load,supermarket,drugstore,scan,promo,philippines

## Age rating
Answer "None" to every content question. AnReceipt's Terms require users to be 18 or older, and sign-up asks people to confirm that.

## App Privacy (Apple "nutrition label")
- **Data used to track you:** None. AnReceipt does not track users across other apps or websites, so no App Tracking Transparency prompt is needed.
- **Data linked to you:**
  - Contact info: Email address, Name, Phone number (only if entered for a mobile load reward). Purpose: App functionality.
  - Purchases: Purchase history (items and totals read from receipts). Purposes: App functionality, Analytics (anonymous totals).
  - Identifiers: User ID. Purpose: App functionality.
- **Data not linked to you:**
  - Photos: receipt photos are sent to be read and then deleted. Purpose: App functionality.

## Google Play "Data safety"
- Data collected: Email address, Name, Phone number (optional, for rewards), Purchase history, Photos (processed, not stored), User IDs.
- Shared with third parties: No (service providers acting for us don't count as sharing).
- Encrypted in transit: Yes.
- Users can request deletion: Yes, in the app (Me → Delete my account) or by email.
- Ads: No. Tracking: No.

## Notes for the App Review team
> AnReceipt lets shoppers in the Philippines photograph store receipts to earn loyalty points.
> Sign-in uses an emailed one-time code. For review, use:
> Email: review@anrepay.com
> Code: (the REVIEW_CODE set in Cloudflare)
> To test scanning, photograph any printed store receipt, or a picture of one on another screen.
> Native features: camera capture (Capacitor Camera), the system share sheet for invites (Capacitor Share), haptic feedback, and in-app account deletion (Me → Delete my account).
> Rewards are loyalty rewards with no cash value and are not purchases. There is no gambling or chance-based element.

## Reviewer login setup (do this before submitting)
In Cloudflare → anreceipt → Settings → Variables and secrets:
- `REVIEW_EMAIL` (Text): review@anrepay.com
- `REVIEW_CODE` (Secret): a 6-digit code you choose and only give to Apple and Google in the review notes
Redeploy after adding them. The reviewer login skips sending an email and accepts only that code for only that email.

## Screenshots to upload
iPhone 6.9" (1320 × 2868) and Android phone (1080 × 1920 or larger): Welcome, Home, Scanning, Receipt result, Promos, Rewards, Invite friends.

## Before going on the stores
- DUNS: needed for an Apple organization account. Until then, a personal Apple account works for TestFlight.
- Google Play: a developer account (US$25 one time). New personal accounts must run a closed test with 12 testers for 14 days before going public.
- Android signing: add the four `ANDROID_KEYSTORE_*` secrets (see README). Play needs the same key for every update.
- Promotions: bonus-point promos for specific products may need a DTI (or FDA, for food, drugs and cosmetics) sales promotion permit.
