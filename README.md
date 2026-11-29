# Pantry

A Flutter grocery shopping app: onboarding, sign-in screens, product browsing, cart, checkout, orders and profile. It runs on sample data and has no backend.

## Screenshots

<table>
  <tr>
    <td align="center"><img src="screenshots/onboarding.png" width="200" alt="Onboarding"/><br/><sub>Onboarding</sub></td>
    <td align="center"><img src="screenshots/welcome.png" width="200" alt="Welcome"/><br/><sub>Welcome</sub></td>
    <td align="center"><img src="screenshots/home.png" width="200" alt="Home"/><br/><sub>Home</sub></td>
    <td align="center"><img src="screenshots/categories.png" width="200" alt="Categories"/><br/><sub>Categories</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="screenshots/product.png" width="200" alt="Product details"/><br/><sub>Product details</sub></td>
    <td align="center"><img src="screenshots/cart.png" width="200" alt="Cart"/><br/><sub>Cart</sub></td>
    <td align="center"><img src="screenshots/checkout.png" width="200" alt="Checkout"/><br/><sub>Checkout</sub></td>
    <td align="center"><img src="screenshots/profile.png" width="200" alt="Profile"/><br/><sub>Profile</sub></td>
  </tr>
</table>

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
