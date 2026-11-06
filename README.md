# Aurelia

<p align="center">
  <img src="assets/icon/aurelia_logo.svg" alt="Aurelia Logo" width="96" height="96">
</p>

<p align="center">
  <strong>Artisan, small-batch coffee ordering application built with Flutter.</strong>
</p>

---

## Overview

**Aurelia** is a cross-platform coffee shop application designed for specialty coffee lovers. Originally converted from the Aurelia v4 screen designs, the application pairs an intentional, tactile aesthetic with a responsive ordering flow. It features three distinct brand themes, a custom canvas-rendered bean mark that scales crisply to any resolution, deep drink customization, a coupon engine, and real-time order tracking.

---

## Features

- **Multi-Theme Brand Engine:**
  - **Espresso:** Cocoa ground, cream type, apricot buttons (the signature roast).
  - **Cream:** Ivory paper, roasted-ink type, vibrant orange accents.
  - **Amber:** Warm sunlit orange field, cream typography, ivory controls.
  - Quick theme toggle directly from the Welcome screen or under **Profile → Appearance**, persisted locally across sessions.

- **Menu & Catalog:**
  - 5 categories: `Hot`, `Iced`, `Cold brew`, `Bakes`, and `Beans`.
  - Search filtering by drink name, roast notes, and ingredients.
  - Featured picks and quick re-order shortcuts.

- **Granular Customisation:**
  - Size selection: Small (-₹20), Medium (base), Large (+₹20).
  - Espresso shots: 1 to 4 shots (additional shots priced at +₹30 per shot).
  - Milk varieties: Whole, Skim, Oat milk, Almond milk.
  - Sweetness profiles: None, Light, Medium, Extra, Sweet.

- **Bag & Smart Pricing Engine:**
  - Dynamic line item quantities and real-time subtotal calculation.
  - Promotional discount engine: Enter coupon code **`AURELIA`** for an instant ₹40 discount.
  - Flexible tipping: ₹0, ₹10, ₹20, or ₹30 barista tips.
  - Flat ₹30 delivery calculation.

- **Checkout & Fulfillment:**
  - Delivery vs. Store pickup toggles.
  - Time slots: ASAP (25-30 min arrival) or scheduled windows.
  - Payment methods: Cash on delivery, UPI, and Card.
  - Tactile slide-to-confirm checkout interaction.

- **Order Tracking:**
  - Multi-stage timeline: *Order received* → *Grinding & pulling shots* → *Out for delivery* → *Delivered*.
  - Courier assignment, vehicle details, contact shortcuts, and dynamic ETA indicators.

- **Store Locator & Rewards:**
  - Store directory covering Bandra West, Colaba Causeway, and Indiranagar with hours, distance, and live closing status.
  - Loyalty points program tracking points earned per order and redeemable vouchers.

---

## Tech Stack

| Layer | Technology |
|---|---|
| **Framework** | [Flutter](https://flutter.dev/) (SDK `>=3.3.0 <4.0.0`) |
| **Language** | [Dart](https://dart.dev/) |
| **Typography** | [Google Fonts](https://pub.dev/packages/google_fonts) (`Fraunces` & `Figtree`) |
| **Persistence** | [shared_preferences](https://pub.dev/packages/shared_preferences) |
| **Testing** | `flutter_test` |
| **Linting** | `flutter_lints: ^5.0.0` |
| **Supported Platforms** | Android, iOS, Web, Windows, macOS, Linux |

---

## Project Structure

```text
AURELIA/
├── .github/
│   └── workflows/
│       ├── ci.yml                 # Automated format, analyze & test checks
│       └── release.yml            # Tag-triggered multi-platform release workflow
├── assets/
│   └── icon/
│       └── aurelia_logo.svg       # Master vector mark
├── docs/
│   └── aurelia-coffee-shop-app-v4.html # Interactive reference design spec (10 screens)
├── lib/
│   ├── main.dart                  # Application entry point, routing & theme wrapper
│   ├── theme.dart                 # Color tokens, typestyles & palette definitions
│   ├── models.dart                # Menu catalog, customization options, stores, cart lines
│   ├── app_state.dart             # State management, cart calculations, order state, persistence
│   ├── screens/
│   │   ├── welcome_screen.dart    # Welcome onboarding & live theme switcher
│   │   ├── shell.dart             # Primary navigation shell & tab controller
│   │   ├── home_screen.dart       # Discovery feed, featured roasts, quick add
│   │   ├── menu_screen.dart       # Categorized menu catalog & search
│   │   ├── customise_screen.dart  # Drink customizer (size, shots, milk, sweetness)
│   │   ├── bag_screen.dart        # Shopping cart, promo code input & tip selection
│   │   ├── checkout_screen.dart   # Address, slot, payment & slide-to-confirm
│   │   ├── confirmed_screen.dart  # Post-checkout order receipt
│   │   ├── tracking_screen.dart   # Live order brew & delivery progress
│   │   ├── stores_screen.dart     # Cafe directory, distances & operating hours
│   │   ├── rewards_screen.dart    # Loyalty tier progress & vouchers
│   │   └── profile_screen.dart    # Account settings, address & appearance
│   └── widgets/
│       ├── art.dart               # Coffee cup illustrations & badges
│       ├── chrome.dart            # Buttons, sliders, pill bars & sheet frames
│       └── mark.dart              # CustomPainter drawing the vector bean mark
├── test/
│   ├── app_state_test.dart        # Unit tests for cart math, promo codes & state
│   └── widget_test.dart           # Widget integration smoke test
├── pubspec.yaml                   # Package manifest & assets configuration
├── LICENSE                        # MIT License
└── README.md                      # Documentation
```

---

## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (version 3.24.0 or higher recommended)
- [Dart SDK](https://dart.dev/get-dart) (bundled with Flutter)
- Target platform toolchain:
  - **Android:** Android Studio / Android SDK (API 34+)
  - **Windows:** Visual Studio 2022 with Desktop development with C++
  - **Web:** Google Chrome or Edge
  - **iOS / macOS:** Xcode 15+ (macOS host required)

---

## Installation & Setup

1. **Clone the repository:**
   ```bash
   git clone https://github.com/nfsprogramming/AURELIA.git
   cd AURELIA
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Verify the environment:**
   ```bash
   flutter doctor
   ```

---

## Running the Application

Launch the application on your connected device or emulator:

```bash
# Auto-detect default connected device
flutter run

# Run on Google Chrome (Web)
flutter run -d chrome

# Run as native Windows desktop app
flutter run -d windows

# Run on connected Android device/emulator
flutter run -d android
```

> **Note on Fonts:** On first launch, `google_fonts` fetches the Fraunces and Figtree typefaces and caches them locally on the device for subsequent offline runs.

---

## Testing & Quality Assurance

Run the test suite and static analysis:

```bash
# Run all unit and widget tests
flutter test

# Run Dart static analysis
flutter analyze

# Verify code formatting
dart format --output=none --set-exit-if-changed .
```

---

## Building Release Artifacts

Build production binaries for target platforms:

```bash
# Android APK
flutter build apk --release

# Web application
flutter build web --release

# Windows desktop executable
flutter build windows --release
```

Release binaries will be generated under the `build/` directory (e.g. `build/app/outputs/flutter-apk/app-release.apk` and `build/web/`).

---

## Releases & Downloads

Pre-built binaries are published on the [GitHub Releases](https://github.com/nfsprogramming/AURELIA/releases) page:

- **Android Package (APK):** `aurelia-v1.0.0.apk`
- **Web Build Bundle:** `aurelia-web-v1.0.0.zip`

Checksums (SHA-256) are provided with every release in `checksums.txt`.

---

## Design Reference

The original UI mockup containing all 10 application screen boards is available in the repository at [docs/aurelia-coffee-shop-app-v4.html](docs/aurelia-coffee-shop-app-v4.html).

---

## Limitations

- **Simulated Services:** Payment processing (UPI/Card) and driver GPS routing are client-side simulations designed for demonstration purposes.
- **Font Fetching:** Initial launch requires internet access to download and cache Fraunces and Figtree font files from Google Fonts.

---

## Contributing

1. Fork the repository.
2. Create a feature branch (`git checkout -b feature/my-feature`).
3. Ensure all tests pass (`flutter test`) and static analysis is clean (`flutter analyze`).
4. Commit your changes (`git commit -m "feat: add feature"`).
5. Push to the branch (`git push origin feature/my-feature`).
6. Open a Pull Request.

---

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
