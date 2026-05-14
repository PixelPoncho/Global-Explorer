# Global Explorer

A Flutter application for discovering countries, managing favorites, and reading regional news and photography. Built to demonstrate production-grade architecture using BLoC/Cubit state management, GoRouter navigation, and Drift local persistence.

**Tech Stack:** Flutter · Cubit/BLoC · GoRouter · Drift · Dio · Material 3

---

## Table of Contents

- [Features](#features)
- [Architecture](#architecture)
- [File Structure](#file-structure)
- [Setup Instructions](#setup-instructions)
- [API Key Configuration](#api-key-configuration)
- [Building & Running](#building--running)
- [Technical Decisions](#technical-decisions)
- [Trade-offs & Constraints](#trade-offs--constraints)
- [Troubleshooting](#troubleshooting)

---

## Features

- **Explore**
  - Browse ~250 countries with flags, regions, population, and capitals
  - Real-time search with 500ms debounce
  - Filter by continent; sort by name or population

- **Country Detail**
  - Full statistics: borders, timezones, currencies, languages, Gini index
  - High-quality photography from Unsplash
  - Regional news headlines from NewsAPI, loaded in parallel with country data

- **Favorites**
  - Add/remove from any screen
  - Drift reactive streams keep all tabs in sync with no manual refresh

- **Offline-first**
  - Country data cached locally with a 1h TTL
  - Stale cache served as a fallback when the network is unavailable
  - Connectivity banner signals offline status in real time

- **Light / Dark theme**
  - Toggle from any screen's AppBar
  - Persisted for the session via a top-level `ValueNotifier`

---

## Architecture

### Design Pattern: MVVM + Cubit

The app uses **MVVM** with **Cubit** as the ViewModel layer, following Flutter's official architecture guide. Each feature owns its cubit alongside its page, giving a clean separation between UI and business logic.

#### Layer Breakdown

```
┌─────────────────────────────────────────┐
│           Presentation Layer            │  Pages, Widgets
│       Views + BlocBuilder consumers     │
└────────────────┬────────────────────────┘
                 │
┌────────────────▼────────────────────────┐
│      State Management (Cubit)           │  Business logic, state transitions
│   - Orchestrates repositories           │
│   - Emits typed states                  │
│   - Debounces search, sorts in-memory   │
└────────────────┬────────────────────────┘
                 │
┌────────────────▼────────────────────────┐
│      Data Layer (Repositories)          │  Cache strategy, error mapping, retries
│   - Offline-first cache tiers           │
│   - Typed exceptions                    │
│   - Keeps HTTP/DB details out of UI     │
└────────────────┬────────────────────────┘
                 │
┌────────────────▼────────────────────────┐
│      Services Layer                     │  Stateless HTTP wrappers (one per API)
│   - Parse responses into typed DTOs     │
│   - Let DioException propagate          │
│   - No cache or DB dependency           │
└────────────────┬────────────────────────┘
         ┌───────┴──────────┐
         ▼                  ▼
    ┌─────────┐       ┌──────────┐
    │  Remote │       │  Local   │
    │  APIs   │       │  Drift   │
    │  (Dio)  │       │ (SQLite) │
    └─────────┘       └──────────┘
```

#### State Management: Cubit everywhere

- All three features use **Cubit** (not BLoC) — state transitions are straightforward method calls, not complex event streams
- `CountryCubit` — search debounce, filter, sort, three-tier cache fallback
- `FavoriteCubit` — drives a Drift stream subscription; reacts to DB changes from any screen
- `CountryDetailCubit` — runs four parallel futures (country details, news, photos, favorite status)

#### Dependency Injection

- GetIt registers dependencies in five ordered phases: DB → Dio instances → services → repositories → cubits
- `CountryDetailCubit` is the exception — created fresh per navigation via `BlocProvider(create:)` so its lifetime matches the detail page rather than being a long-lived singleton

### MVVM Conformance

The codebase was reviewed against the [Flutter architecture guide](https://docs.flutter.dev/app-architecture/guide). It follows MVVM closely with one pragmatic deviation.

**What aligns:**

- **Dumb views** — pages use `BlocBuilder`/`BlocSelector` to render state and call cubit methods on user interaction; no business logic leaks into widgets
- **1:1 View / ViewModel** — each page has exactly one cubit; `CountryDetailCubit` is scoped per navigation via `BlocProvider(create:)` rather than a long-lived singleton, which matches the guide's recommendation
- **Command pattern** — cubits expose named methods (`loadCountries`, `searchCountries`, `toggleFavorite`, `filterByRegion`) that encapsulate logic and hide implementation from the View
- **Many-to-many Repository / ViewModel** — `CountryDetailCubit` uses four repositories in parallel, which the guide explicitly encourages
- **Repositories as source of truth** — caching, retry logic, error mapping, and offline fallback all live in the repository layer, not in cubits

**Services layer:**

The guide defines a distinct stateless **Services** layer below Repositories (one class per external data source). This codebase implements that layer fully:

```
Cubit → Repository → Service → External API
```

- `CountriesApiService` — wraps the REST Countries API, returns `RestCountryDto` objects
- `NewsApiService` — wraps NewsAPI `/top-headlines` and `/everything`, returns `NewsArticleDto` objects
- `UnsplashApiService` — wraps Unsplash `/search/photos`, `/photos/random`, and `/photos/{id}`, returns `UnsplashPhoto` objects

Services are stateless HTTP wrappers: they make one Dio call, parse the response into typed DTOs, and return. `DioException` propagates unchanged so repositories can apply retry logic and error mapping. Cache strategy, retry, and domain model mapping stay in the repository layer — services have no database dependency.

---

## File Structure

```
lib/
├── main.dart                          # App entry point; top-level theme ValueNotifier
│
├── config/
│   ├── api_config.dart                # Base URLs, API keys, cache TTLs, rate-limit constants
│   ├── app_theme.dart                 # Material 3 light/dark themes (Noto Sans, blue seed)
│   ├── dio_provider.dart              # Dio factory — one instance per API
│   └── router.dart                    # GoRouter: StatefulShellRoute tabs + /country/:code
│
├── models/
│   ├── country.dart                   # Country domain model (Equatable, json_serializable)
│   ├── country.g.dart                 # Generated JSON serialisation
│   ├── news.dart                      # NewsArticle domain model
│   ├── news.g.dart                    # Generated JSON serialisation
│   ├── photo.dart                     # Photo domain model
│   ├── photo.g.dart                   # Generated JSON serialisation
│   └── dtos/
│       ├── rest_countries_dto.dart    # DTO for REST Countries /all response
│       ├── rest_countries_dto.g.dart  # Generated
│       ├── news_dto.dart              # DTO for NewsAPI response
│       └── unsplash_dto.dart          # DTO for Unsplash response
│
├── data/
│   ├── database/
│   │   ├── app_database.dart          # Drift DB: schema, migrations, query helpers
│   │   └── app_database.g.dart        # Generated Drift code (do not edit)
│   │
│   ├── datasources/
│   │   └── remote/
│   │       ├── countries_api_service.dart  # REST Countries HTTP wrapper → RestCountryDto
│   │       ├── news_api_service.dart        # NewsAPI HTTP wrapper → NewsArticleDto
│   │       └── unsplash_api_service.dart   # Unsplash HTTP wrapper → UnsplashPhoto
│   │
│   └── repositories/
│       ├── repositories.dart          # Barrel export
│       ├── country_repository.dart    # REST Countries + 1h SQLite cache + offline fallback
│       ├── favorites_repository.dart  # Local-only; Drift reactive streams
│       ├── news_repository.dart       # NewsAPI + 24h cache; top-headlines → everything fallback
│       └── photo_repository.dart      # Unsplash + 30-day cache
│
├── presentation/
│   ├── pages/
│   │   ├── explore/
│   │   │   ├── explore_page.dart      # Browse/search/filter page
│   │   │   └── cubit/
│   │   │       ├── country_cubit.dart
│   │   │       └── country_state.dart
│   │   │
│   │   ├── favorites/
│   │   │   ├── favorites_page.dart    # Saved countries with search and sort
│   │   │   └── cubit/
│   │   │       ├── favorites_cubit.dart
│   │   │       └── favorites_state.dart
│   │   │
│   │   └── detail/
│   │       ├── country_detail_page.dart  # Stats, photos, news, border chips
│   │       └── cubit/
│   │           ├── country_detail_cubit.dart
│   │           └── country_detail_state.dart
│   │
│   └── widgets/
│       ├── app_error_widget.dart      # Error/empty state with optional retry button
│       ├── connectivity_banner.dart   # Animated offline indicator
│       ├── country_card.dart          # List tile with flag, stats, heart toggle
│       ├── flag_image.dart            # Cached flag from flagcdn.com with code fallback
│       ├── loading_shimmer.dart       # Skeleton placeholders for list and detail page
│       ├── region_filter_bar.dart     # Scrollable continent filter chips
│       ├── sort_menu_button.dart      # Popup sort menu (name / population)
│       └── theme_toggle_button.dart   # AppBar light/dark toggle
│
└── service_locator.dart               # GetIt registrations (DB → Dio → repos → cubits)

test/
├── widget_test.dart
└── cubits/
    ├── country_cubit_test.dart
    ├── country_detail_cubit_test.dart
    └── favorites_cubit_test.dart
```

### Key Directory Explanations

- `config/`: App-wide constants: theme, routing, Dio factories, API keys and cache TTLs
- `models/`: Domain models used throughout the app; `.g.dart` files are generated
- `models/dtos/`: API-specific response shapes returned by services and mapped to domain models by repositories
- `data/database/`: Drift schema definitions, migration guards, and typed query helpers
- `data/datasources/remote/`: Stateless HTTP wrappers (one per API); parse raw responses into DTOs and let `DioException` propagate
- `data/repositories/`: Cache strategy, error mapping, and retry logic; maps DTOs to domain models; keeps HTTP/DB details out of cubits
- `presentation/pages/`: Each feature owns its page and cubit in the same directory
- `presentation/widgets/`: Reusable widgets shared across pages
- `service_locator.dart`: GetIt registrations in dependency order: DB → Dio → services → repositories → cubits

---

## Setup Instructions

### Prerequisites

- **Flutter SDK** ≥ 3.10.0 (`flutter --version`)
- **Dart SDK** ≥ 3.0.0
- **Platform** — Android API 21+ or iOS 12.0+

### 1. Clone and install

```bash
git clone https://github.com/PixelPoncho/Global-Explorer.git
cd Global-Explorer
flutter pub get
```

### 2. Generate code

This project uses code generation for model serialisation (`json_serializable`) and the Drift database layer. Run once after cloning, and again after modifying any annotated model or Drift table:

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 3. Configure API keys

See [API Key Configuration](#api-key-configuration) below.

### 4. Verify

```bash
flutter analyze
flutter doctor
```

---

## API Key Configuration

### Keys required

- **NewsAPI**: set `newsApiKey` in `lib/config/api_config.dart`
  - Sign up at newsapi.org; free tier, 500 req/day
- **Unsplash**: set `unsplashAccessKey` in `lib/config/api_config.dart`
  - Create an app at unsplash.com/developers; free tier, 50 req/hour
- **REST Countries**: no key required

### Keeping keys out of source control

The simplest approach for a personal project is to keep `api_config.dart` gitignored. For CI/CD or shared environments, use `--dart-define`:

```dart
// lib/config/api_config.dart
class ApiConfig {
  static const newsApiKey = String.fromEnvironment('NEWS_API_KEY');
  static const unsplashAccessKey = String.fromEnvironment('UNSPLASH_KEY');
}
```

```bash
flutter run \
  --dart-define=NEWS_API_KEY=your_key \
  --dart-define=UNSPLASH_KEY=your_key
```

---

## Building & Running

- **Development** — `flutter run`
- **Android APK** — `flutter build apk --release`
- **Android App Bundle** (Play Store) — `flutter build appbundle --release`
- **iOS** — `flutter build ios --release`
- **iOS IPA** — `flutter build ipa --release`
- **Tests** — `flutter test`
- **Tests with coverage** — `flutter test --coverage`

---

## Technical Decisions

### GoRouter + StatefulShellRoute
- `StatefulShellRoute.indexedStack` keeps each tab's widget tree alive across tab switches
- Without it, navigating to Favorites and back would re-trigger the country list network request

### Drift (SQLite)
- Chosen over Hive or SharedPreferences for type-safe compile-time queries and reactive `watch()` streams
- Proper migration support via `onUpgrade` guards; safe for users upgrading across multiple versions
- `expiresAt` column enforces cache TTLs at the SQL level with no background cleanup job needed

### Three Dio instances
- One instance per API (REST Countries, NewsAPI, Unsplash) rather than a shared instance
- Each API has a different base URL, auth scheme, and error vocabulary
- A shared instance would require per-request conditional logic in interceptors

### Offline-first country cache
- Three tiers: fresh SQLite (< 1h) → API fetch + cache write → stale SQLite fallback
- The stale fallback means users in airplane mode still see the country list rather than an error

### NewsAPI dual-endpoint fallback
- `/top-headlines?country=` only covers ~54 country codes (mostly Western Europe and North America)
- When it returns empty, the repository falls back to `/everything?q=` which covers all 250+ countries

### CountryDetailCubit scoping
- Created fresh per navigation via `BlocProvider(create:)` rather than as a GetIt singleton
- Each country page starts with clean state and the cubit is disposed on pop
- Correct MVVM scoping: ViewModel lifetime matches View lifetime

---

## Trade-offs & Constraints

### Trade-offs

- **Cubit over BLoC**: less boilerplate and sufficient for these features; no formal event audit trail
- **Drift over Firebase**: offline-first and no vendor lock-in; no cloud sync out of the box
- **GoRouter**: deep linking and tab state preservation; more setup than basic Navigator
- **Code generation**: type safety and less manual mapping; must rerun `build_runner` after schema changes
- **Separate Dio instances**: clean per-API config and interceptors; three instances in memory

### Known constraints

- **API rate limits**: NewsAPI 500 req/day, Unsplash 50 req/hour; mitigated by 24h and 30-day caches
- **REST Countries field cap**: `/all` enforces a 10-field maximum; borders, timezones, and Gini index are only available from `/alpha/{code}` on the detail page
- **Border codes are cca3**: the REST Countries border array uses three-letter codes (e.g. `FRA`), not the two-letter codes (`FR`) stored in the cache; `getCountryByCode` falls back to `/alpha/` to resolve these
- **First launch requires network**: no pre-seeded database; the first country list load always hits the API

---

## Troubleshooting

- **`StateError: Bad state: No element` on detail page**
  - Ensure the country model is properly serialised
  - Rerun `dart run build_runner build --delete-conflicting-outputs`

- **API responses return 401/403**
  - Check the keys in `api_config.dart`
  - Unsplash returns 403 if the app is not approved for production; the development key works for testing

- **Database migration error after schema change**
  - Clear app data on the device, or uninstall and reinstall
  - Android: `adb shell pm clear com.example.global_explorer`

- **GoRouter deep links not working on Android**
  - Deep linking requires intent filters in `android/app/src/main/AndroidManifest.xml`
  - See the [GoRouter deep linking guide](https://pub.dev/packages/go_router)

---

## Future Enhancements

- [ ] Country comparison feature
- [ ] Multi-language support (i18n)
- [ ] User reviews/ratings for countries
- [ ] Export favorites as PDF
- [ ] Push notifications for regional news

---

## Resources & References

- **Flutter Architecture**: https://docs.flutter.dev/app-architecture/guide
- **BLoC Library**: https://bloclibrary.dev
- **GoRouter Docs**: https://pub.dev/packages/go_router
- **Drift Documentation**: https://drift.simonbinder.eu/
- **Material Design 3**: https://m3.material.io/
- **Dart Documentation**: https://dart.dev/guides

---

**Last updated:** May 2026 · **Version:** 1.0.0
