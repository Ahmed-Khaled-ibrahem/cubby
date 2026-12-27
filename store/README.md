# Publishing Cubby

## Before anything else
- [ ] Test everything on a real phone with a release build (`flutter run --release`): solving, scanning, lessons, voice and sounds.
- [ ] Decide on the app ID `com.cubby.by.ahmed.cubby`. **It can never change after the first upload.**
- [ ] Search both stores for the name "Cubby". The App Store refuses a name that is already taken.
- [ ] Put a public contact email in both `docs/privacy-policy-en.html` and `docs/privacy-policy-ar.html`, in place of `CONTACT_EMAIL`. Then host them, for example with GitHub Pages from the `docs` folder, and give each store language its own page.

## Screenshots
Take six on the phone in English and six in Arabic, and save them in `screenshots/raw/en` and `screenshots/raw/ar`:
`1-solve.png`, `2-scan.png`, `3-learn.png`, `4-teach.png`, `5-practice.png`, `6-play.png`.

With the phone connected: `adb exec-out screencap -p > store/screenshots/raw/en/1-solve.png`

Then run `python3 store/tools/frame_screenshots.py`. It cuts off the status bar, adds captions and makes the right sizes for both stores.
Look at the results: Apple doesn't accept screenshots that show an Android phone's bars.

## Google Play
1. Run `store/tools/create_upload_key.sh` once, in your own terminal. Back up the key and its password.
2. Run `flutter build appbundle`. The result is `build/app/outputs/bundle/release/app-release.aab`.
3. In Play Console, create the app: free, app (not game), category Education.
4. Upload the bundle to a **closed test** first. A personal account made after 13 November 2023 needs at least 12 testers who stay in the test for 14 days before it can ask for production access.
5. Fill in the store page from `listing/en.md` and `listing/ar.md`, with `graphics/play-icon-512.png`, the feature graphic for each language and the screenshots.

App content answers:
- Data safety: collects no data, shares no data.
- Ads: none. Access: everything works without an account.
- Content rating: no violence, user content, purchases or location.
- Target audience: 13 and over is simplest. Including younger children brings in Google's Families rules.

## App Store
1. Join the Apple Developer Program (paid, yearly).
2. In App Store Connect, create the app with the ID above, category Education, and add Arabic as a second language.
3. Run `flutter build ipa`, then upload `build/ios/ipa/*.ipa` with Apple's Transporter app.
4. Try it on a real iPhone with TestFlight. The app has only been built for iPhone so far, never run on one.
5. Fill in the page from the same listing files, with the `app-store` screenshots.

Answers:
- App privacy: data not collected.
- Encryption: already answered in `Info.plist`.
- Age rating: "none" to every question.
- The page also needs a support address. The privacy page with your email can serve as one.
- Note for the reviewer: "To try the app without a cube, open Solve and tap the dice button at the top to fill in a random cube."

## Every update
Raise `version` in `pubspec.yaml`. The number after `+` must go up with each upload, for example `1.0.1+2`.
