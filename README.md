# outspotted-web

Marketing website for the OutSpotted nightlife discovery app, built with Flutter web.

```
lib/
├── main.dart                  # app entry, theme, page scaffold and scroll-to-section nav
├── theme/app_colors.dart      # brand colours (match the app's lib/constants/app_colors.dart) + breakpoints
├── widgets/
│   ├── common.dart            # Logo, buttons, cards, section layout helpers, live dot
│   └── phone_mockup.dart      # illustrative phone showing the map and "Happening Now" card
└── sections/                  # header, hero, features, how it works, pricing, download + footer
assets/
├── fonts/                     # Montserrat (bundled, no runtime font fetching)
└── images/logo-mark.svg
web/                           # HTML shell, favicon, PWA icons and manifest
```

## Run locally

```sh
flutter pub get
flutter run -d chrome
```

## Test

```sh
flutter test
```

## Build and deploy

```sh
flutter build web --release
```

Upload the contents of `build/web/` to any static host (Firebase Hosting, Netlify, Vercel, GitHub Pages, S3).

## Before launch

- Hook the App Store / Google Play buttons in `lib/sections/download_section.dart` up to the real store listings
  (they currently show a "coming soon" message).
- Pricing in `lib/sections/pricing_section.dart` mirrors `assets/data/packages.json` in the app repo; update both together.
