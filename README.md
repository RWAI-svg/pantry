# Pantry

A Flutter grocery shopping app: onboarding, sign-in screens, product browsing, cart, checkout, orders and profile. It runs on sample data and has no backend.

## Run

```sh
flutter pub get
flutter run -d chrome
```

## Build and serve

```sh
flutter build web --release --no-web-resources-cdn
python -m http.server 8080 --bind 127.0.0.1 --directory build/web
```

Then open http://localhost:8080.
