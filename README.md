# Osho Tapoban (Flutter)

A companion app for [tapoban.com/en](https://www.tapoban.com/en) — the Osho
Tapoban meditation commune in Nagarjun Forest, Kathmandu. Built to be
compiled entirely on **Codemagic** (`codemagic.yaml` in the repo root); no
local Flutter SDK is required to work on this repo.

## What's in v1

- **Programs** — all listed retreats/therapies (Aug–Dec 2026) plus the
  online Shaktipat Satsang, with detail pages.
- **The Ashram / About Osho / Swami Anand Arun** — content mirrored from the
  live site.
- **Book a Visit** — collects the same info as the site's booking form, then
  hands it to WhatsApp or email (there's no booking API yet — the real site
  itself confirms bookings by reception, not checkout).
- **Reminders** — local, on-device notifications the day before a program
  starts. No server involved.
- **Quick-contact bar** — one-tap Call / WhatsApp / Email, since that's how
  booking actually works today.

Program data lives in `lib/data/program_repository.dart` as static data
captured from the live site. It's written behind a `ProgramRepository`
class so wiring up a real backend later means changing that one file, not
the screens.

## Building on Codemagic

Push to a repo Codemagic can see, then run the `android-release` workflow.
It will:

1. Write `android/key.properties` if a keystore is configured (Codemagic ▸
   Team settings ▸ Code signing identities → reference it in
   `codemagic.yaml` under `android_signing`), otherwise fall back to debug
   signing.
2. `flutter pub get`
3. `dart run flutter_launcher_icons` (generates launcher icons from
   `assets/icon/icon.png`, the site's own mark)
4. `flutter build apk --release` and `flutter build appbundle --release`

Artifacts (`.apk` / `.aab`) are emailed to the configured recipient on
success or failure.

## App identity

- Name: **Osho Tapoban**
- Android package: `com.oshotapoban.app`
- Launcher icon: copied from `https://www.tapoban.com/icon.png`
