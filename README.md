<p align="center">
  <img src="screenshots/hero-banner.svg" alt="VeggieMart — Farm-to-Home Fresh Produce Marketplace" width="100%" />
</p>

# VeggieMart — Farm-to-Home Fresh Produce (`VeggieMart`)

**Type:** Flutter app — fresh produce marketplace, curated meal bundles & demo mandi rate board

Built from the original repository's Smart India Hackathon 2024 / Kisan Suvidha reference notes into a complete, runnable Flutter Web & Mobile application connecting demo consumers and direct-listing farmers — persisted offline via `shared_preferences`.

## Screenshots

![VeggieMart Market screen with weight-pricing produce cards at 1440px](screenshots/after-market-1440.png)
![VeggieMart Mandi Rate Board and Farmer Direct Sell form at 1440px](screenshots/after-mandi-1440.png)
![VeggieMart responsive mobile layout at 375px](screenshots/after-mobile-375.png)

## What it does

- Turns the previously empty starter repo (`reference links.txt`, empty `FLUTTER CODE FILES` & `PPT`) into a complete 4-tab farm-to-home produce marketplace (`Market`, `Bundles`, `Mandi`, `Basket`).
- Supports **live weight-based pricing** (`250g`, `500g`, `1kg`), one-tap **Curated Harvest Bundles**, a **Mandi Rate Board** comparing illustrative farm-gate vs direct retail prices, and a **Farmer Direct Sell** form that publishes new lots straight into the Market catalog.
- Persists basket items, favorites, farmer-published lots, orders, and light/dark theme locally using `shared_preferences`.

## Features

- **Market**: Search, category chips (`All`, `Leafy Greens`, `Root Veggies`, `Essentials`, `Fruits`, `Herbs & Spices`), **Organic** & **In Season** filters, live `250g / 500g / 1kg` weight selectors with dynamic price scaling, favorites toggle, and clean botanical monogram cards (zero broken external image URLs).
- **Harvest Bundles**: 3 curated kitchen starter boxes (`Everyday Curry Starter Pack`, `Crisp Greens & Salad Bowl`, `Seasonal Orchard Box`) — one tap adds all included items to the basket.
- **Mandi Rate Board & Farmer Direct**: Full-width comparative rate table (demo data clearly labeled) with `Up`/`Down`/`Steady` indicators + **Publish Harvest Lot** form adding new farmer lots live to the catalog.
- **Basket & Delivery Slots**: Quantity steppers, demo promo codes (`FRESH10` 10% off, `FARMFREE` free delivery), delivery slot selector, demo order checkout, and local Order Tracker.
- **Responsive & Accessible**: Adaptive `NavigationRail` (`>= 900px`) / `NavigationBar` (`< 900px`), light & dark botanical forest themes.

## Tech used

```mermaid
flowchart LR
    Shell["4-Tab Produce Shell\n(Market · Bundles · Mandi · Basket)"] --> Store["VeggieStore (Provider)\nWeight Pricing · Bundles · Lots · Orders"]
    Store --> Prefs[("shared_preferences\n(local persistence)")]
    Farmer["Farmer Direct Lot Form"] --> Store
```

- Flutter 3.44+ / Dart 3.12+ (Material 3)
- `provider` (state management), `shared_preferences` (local storage), `cupertino_icons`

## Project structure

```text
VeggieMart/
├── lib/
│   ├── main.dart                          # App bootstrap & theme wiring
│   └── src/
│       ├── theme/app_theme.dart           # Farm-linen / forest-green light & dark themes
│       ├── models/produce_models.dart     # ProduceItem, Bundle, BasketLine, HarvestOrder
│       ├── data/seed_produce.dart         # 12 demo produce items & 3 curated bundles
│       ├── state/veggie_store.dart        # ChangeNotifier + shared_preferences persistence
│       └── screens/                       # Shell, Market, Bundles, Mandi/Farmer, Basket
├── test/widget_test.dart                  # Basic widget smoke test
├── screenshots/                           # Verified desktop & mobile QA captures
├── web/                                   # Web entry point, SVG favicon & manifest
├── reference links.txt                    # Original SIH 2024 & Kisan Suvidha links preserved
├── pubspec.yaml                           # Minimal cross-platform dependencies
└── README.md                              # This file
```

## How to run it

From a fresh clone:

```bash
git clone https://github.com/SnvvSuchandraEtti/VeggieMart.git
cd VeggieMart
flutter pub get
flutter run -d chrome
```

To verify static analysis and build the web bundle:

```bash
flutter analyze
flutter build web --debug --no-wasm-dry-run
```

## Verification notes

- Verified via `flutter analyze` (`0` issues), `flutter build web --debug --no-wasm-dry-run`, and live browser QA at `1440px` & `375px` (`0` console errors, `0` failed requests, `0` RenderFlex overflows after card height & chip polish).
- *Environment note:* Release web shader compilation (`impellerc.exe`) and `flutter test` (`flutter_tester.exe`) are blocked locally by Windows Application Control; see `test/widget_test.dart` for running tests on unrestricted hosts.

## What was improved

| Before | Now |
|---|---|
| Only `reference links.txt` and empty placeholder files | Full runnable 4-tab Flutter marketplace & farmer-direct app |
| No runnable UI or state management | Live weight pricing, bundles, mandi board, delivery slots & order tracker |
| Minimal 9-line README | Full documentation with verified screenshots and clear demo labeling |

## Known limitations

- All produce rates, mandi comparisons, farm origins, and checkout flows are **fictional demo data** persisted locally via `shared_preferences` (no live mandi API or payment gateway).
- Original pre-upgrade repository state remains preserved under the `original-before-upgrade` git tag.
