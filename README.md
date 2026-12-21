<div align="center">

<img src="play_store_1024.png" alt="RestoQR Partner Logo" width="96" height="96" />

# RestoQR — Restaurant Partner App

**Manage digital QR menus, promotional banners, live analytics, customer reviews, and custom menu themes — backed by Supabase and a smart Drift SQLite offline-first cache.**

[![Flutter](https://img.shields.io/badge/Flutter-3.11%2B-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%5E3.11.0-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Supabase](https://img.shields.io/badge/Supabase-Postgres%20%2B%20RLS%20%2B%20Realtime-3ECF8E?logo=supabase&logoColor=white)](https://supabase.com)
[![Drift SQLite](https://img.shields.io/badge/Drift-2.36%20SQLite%20Cache-4C5FD5?logo=sqlite&logoColor=white)](https://drift.simonbinder.eu)
[![BLoC](https://img.shields.io/badge/State-BLoC%20%2F%20Hydrated%20Cubit-00A8E8)](https://bloclibrary.dev)
[![Languages](https://img.shields.io/badge/i18n-7%20Languages%20%2B%20RTL-F59E0B)](#-localization--7-languages)
[![Responsive](https://img.shields.io/badge/Layout-All%20Mobile%20%26%20Tablet%20Sizes-8B5CF6)](#-responsive-design-system)
[![Themes](https://img.shields.io/badge/Theme-Light%20%26%20Dark%20Mode-111827)](#-screenshots-light--dark-mode)

<p align="center">
  <a href="#-screenshots-light--dark-mode">Screenshots</a> •
  <a href="#-features-overview">Features</a> •
  <a href="#-responsive-design-system">Responsive UI</a> •
  <a href="#-smart-drift-caching-architecture">Drift Cache</a> •
  <a href="#-supabase-backend--security">Backend & Security</a> •
  <a href="#-project-architecture">Architecture</a> •
  <a href="#-tech-stack">Tech Stack</a> •
  <a href="#-getting-started">Getting Started</a>
</p>

</div>

---

## 📸 Screenshots (Light & Dark Mode)

Every screen adapts seamlessly to **Light Mode**, **Dark Mode**, **Mobile & Tablet** layouts, and **7 languages** (including RTL for Arabic).

### Core Dashboard, Analytics, Reviews & Menu

| Screen | Light Mode | Dark Mode |
| :--- | :---: | :---: |
| **Home Dashboard**<br/><sub>Live Analytics Overview, Top Items, Active Banners & Latest Reviews</sub> | <img src="docs/screenshots/home_light.png" alt="Home Light Mode" width="260" /> | <img src="docs/screenshots/home_dark.png" alt="Home Dark Mode" width="260" /> |
| **Analytics Details**<br/><sub>Period presets (All Time, Today, 7D, 30D, Custom) & full event breakdown</sub> | <img src="docs/screenshots/analytics_light.png" alt="Analytics Details Light Mode" width="260" /> | <img src="docs/screenshots/analytics_dark.png" alt="Analytics Details Dark Mode" width="260" /> |
| **Customer Reviews**<br/><sub>5★–1★ distribution bars, shimmering filter pills & infinite scroll</sub> | <img src="docs/screenshots/reviews_light.png" alt="Customer Reviews Light Mode" width="260" /> | <img src="docs/screenshots/reviews_dark.png" alt="Customer Reviews Dark Mode" width="260" /> |
| **My Menu & Categories**<br/><sub>Offers hub, item counts, per-category visibility toggles & CRUD</sub> | <img src="docs/screenshots/menu_light.png" alt="My Menu Light Mode" width="260" /> | <img src="docs/screenshots/menu_dark.png" alt="My Menu Dark Mode" width="260" /> |

<details>
<summary><b>📱 View More Screens — QR Code Studio, Website Customization, Promotional Banners & Profile (Light & Dark)</b></summary>

<br />

| Screen | Light Mode | Dark Mode |
| :--- | :---: | :---: |
| **QR Code Studio**<br/><sub>Save to Gallery, Open Link, Share & Print/PDF export</sub> | <img src="docs/screenshots/qr_light.png" alt="QR Code Light Mode" width="260" /> | <img src="docs/screenshots/qr_dark.png" alt="QR Code Dark Mode" width="260" /> |
| **Website Customization**<br/><sub>Live color pickers (`flex_color_picker`), font styles & card radius</sub> | <img src="docs/screenshots/website_light.png" alt="Website Customization Light Mode" width="260" /> | <img src="docs/screenshots/website_dark.png" alt="Website Customization Dark Mode" width="260" /> |
| **Promotional Banners**<br/><sub>Active / Completed tabs, click metrics, expiry dates & live toggle</sub> | <img src="docs/screenshots/banners_light.png" alt="Promotional Banners Light Mode" width="260" /> | <img src="docs/screenshots/banners_dark.png" alt="Promotional Banners Dark Mode" width="260" /> |
| **Profile & Settings**<br/><sub>Business details, OTP-verified password change, language & theme toggle</sub> | <img src="docs/screenshots/profile_light.png" alt="Profile Light Mode" width="260" /> | <img src="docs/screenshots/profile_dark.png" alt="Profile Dark Mode" width="260" /> |

</details>

---

## 🌟 Features Overview

| Pillar | Capabilities |
| :--- | :--- |
| **📊 Analytics System** | Responsive Home **Analytics Overview** brief + dedicated **Analytics Details** view powered by `get_restaurant_analytics` RPC with period presets (**All Time**, **Today**, **7 Days**, **30 Days**, **Custom** date range), tracking **Menu Visits**, **Item Views**, **Item Cart Adds**, **Offer Views**, **Offer Cart Adds**, **Banner Clicks**, **Favorites**, **Unique Sessions**, and live catalog counts. |
| **⭐ Ratings & Reviews** | Home summary card + latest 5 customer reviews loaded in parallel (`Future.wait`), plus a full **Customer Reviews** view with 5★–1★ percentage distribution bars, shimmering star-rating filter pills, and infinite scroll pagination (20 comments per page triggered at 70% scroll, ordered by `created_at DESC`). |
| **🍽️ Menu, Items & Offers** | Full CRUD for **Categories**, **Menu Items** (multi-image compressed uploads, ingredients, per-item visibility, time-bound percentage discounts with automatic expiry stripping, `ItemControlMenu` wired via `ItemCubit`), and **Bundle Offers** (`OfferControlMenu` wired via `OfferCubit`, embedded item bundles, scheduling). |
| **🎨 Website Customization & Banners** | Live preview editors powered by `flex_color_picker` for **Brand Primary Color**, **Background Color**, **Font Style** (`Lato`, `Roboto`, `Open Sans`), and **Card Border Radius**, plus **Promotional Banners** management (`Active` / `Completed` tabs, redirect links, click counts, expiration scheduling). |
| **📱 QR Code Studio** | Dynamic QR generation for the restaurant's live menu URL with one-tap **Save to Gallery** (`gal`), **Open in Browser** (`url_launcher`), **Share** (`share_plus`), **Copy URL**, and **Print / PDF** (`printing` + `pdf`). |
| **🔐 Auth, Business Hours & Security** | Two-step sign-up with **Mapbox** location picker and **12-hour Open/Close time pickers** (`p_opens_at`, `p_closes_at`), strict password rules (uppercase, lowercase, number, special character, minimum length), OTP verification (`pinput`) for registration, forgot password, and **in-app Change Password** from Profile Settings. |
| **🧭 Persistent 5-Tab Navigation** | Clean bottom navigation via `persistent_bottom_nav_bar` across **Home**, **My Menu**, **QR Code** (center action), **Website**, and **Profile** — plus app version update dialogs, maintenance mode, and Sentry crash recovery. |
| **📐 Adaptive & Responsive UI** | Built-in `Responsive` design system (`lib/Core/Utils/responsive.dart`) scaling widgets proportionally across **compact phones** (`< 360dp`), **standard phones** (`360–599dp`), **tablets/foldables** (`>= 600dp`), and **short/landscape** viewports (`< 620dp` height) with semantic spacing, padding, icon, and radius defaults. |

---

## 📐 Responsive Design System

Every screen and widget scales smoothly from compact 320dp phones up to tablets and landscape viewports through a single source of truth in [`lib/Core/Utils/responsive.dart`](lib/Core/Utils/responsive.dart):

- **Proportional Scaling with Safe Clamps**: Scales from a `375×812` reference baseline with a global `sizeFactor = 0.9` multiplier and clamped min/max bounds so elements stay balanced on tiny screens without blowing up on tablets.
- **Semantic Defaults First**: Standard UI dimensions (card paddings, `ListTile` paddings, icon badges, gaps, border radii, icon sizes) use zero-parameter semantic helpers — keeping explicit numeric overrides strictly for exceptional/custom widgets (e.g., QR code size, banner preview heights, hero illustrations, OTP boxes, thumbnails).
- **Centered Max-Width Layouts**: `ResponsiveConstrainedBody` caps content width on tablets and large screens using named presets (`compactMaxWidth: 520`, `contentMaxWidth: 680`, `wideMaxWidth: 760`).
- **Overflow-Safe Adaptive Patterns**: Short/landscape layouts switch cleanly (e.g., `OnboardingPage` horizontal `Row`, stacked `_BusinessHoursSection` below `310dp`, `Wrap` date chips on `OfferCard`, scrollable `QrCodePage` & `AppCrashView`, and ellipsis-safe headers for long localized strings).

<details>
<summary><b>🧩 Inspect Responsive Breakpoints & Semantic Token API</b></summary>

<br />

### Breakpoints & Horizontal Margins
| Viewport Class | Width / Height | Horizontal Padding |
| :--- | :---: | :---: |
| **Compact Phone** | `< 360dp` | `12dp` |
| **Standard / Large Phone** | `360dp – 599dp` | `16dp` |
| **Tablet / Foldable** | `>= 600dp` | `24dp` |
| **Short / Landscape** | Height `< 620dp` | Adaptive compact layout & scroll fallback |

### Semantic Helpers (`Responsive`)
| Category | Helpers | Notes |
| :--- | :--- | :--- |
| **Paddings** | `cardPadding`, `listTilePadding`, `iconBoxPadding`, `pagePadding` | Hardcoded defaults with optional overrides for exceptions |
| **Gaps / Spacings** | `gapXs` (4), `gapSm` (8), `gapMd` (12), `gapLg` (16), `sectionGap` (24), `pageBottomGap` (32), `vGap` | Width- & height-aware rhythm |
| **Border Radii** | `smRadius` (8), `tileRadius` (12), `cardRadius` (16) | Consistent corner curvature |
| **Icons & Controls** | `iconSm` (16), `iconMd` (20), `iconLg` (22), `trailingIcon` (16), `iconBoxSize` (38), `buttonHeight` | Scales proportionally with `sizeFactor` |
| **Custom Primitives** | `w`, `h`, `icon`, `radius`, `spacing` | Reserved for exceptional/custom widget dimensions |

</details>

---

## ⚡ Smart Drift Caching Architecture

RestoQR uses **Drift (`2.36.0`) + `drift_flutter` (`0.3.1`)** over local SQLite (**WAL mode**, `synchronous = NORMAL`) as a fast relational cache for **Categories**, **Items**, **Offers**, **Banners**, **Comments / Reviews** (including `user_phone`), and **Profile Info**.

- **First-Load / Invalidation-Only Reads**: Every repository checks `CacheMetadata.isValid` first (including legitimately empty lists). Supabase is only hit on the first load, an explicit `forceRefresh`, or when data has actually changed.
- **Dual-Write Mutations**: Every local action (add, edit, delete, visibility toggle, discount update, profile update) writes to **Supabase** and immediately mirrors the confirmed result into **Drift**, keeping caches valid with zero redundant refetches.
- **Request Coalescing**: Concurrent in-flight fetches for the same cache key are deduplicated (`CacheManager.coalesce`).
- **Auto-Wipe on Sign-Out / Null Session**: Bound to `Supabase.instance.client.auth.onAuthStateChange` in `main.dart` — signing out, switching accounts, or receiving a `null` session deletes all 6 Drift tables, runs `VACUUM` to purge deleted pages from disk, and resets all singleton in-memory repository caches.

```mermaid
flowchart LR
    UI["BLoC / Cubit UI"] --> Repo["Repository Layer"]
    Repo --> Check{"Drift CacheMetadata\nisValid?"}
    Check -- "Yes (0 network calls)" --> Drift[("Drift SQLite (WAL)\n6 Indexed Tables")]
    Check -- "No (First Load / Invalidated)" --> Coalesce["CacheManager.coalesce()"]
    Coalesce --> Supa[("Supabase Postgres\nRPCs & Tables")]
    Supa --> WriteDrift["Atomic Batch Upsert +\nMark Valid in Drift"]
    WriteDrift --> Drift
    Action["User Mutation\n(Add / Edit / Delete / Toggle)"] --> DualSupa["1. Write to Supabase"]
    DualSupa --> DualDrift["2. Write-Through to Drift +\nCross-Entity Sync"]
    DualDrift --> Drift
    RT["Supabase Realtime\npostgres_changes"] -- "Remote change\n(outside 2.5s echo window)" --> Invalidate["Invalidate Affected Scope"]
    Invalidate --> Drift
    Auth["Sign Out / Null Session /\nUser Switch"] --> Wipe["clearAll() + VACUUM +\nReset Repo Memory"]
    Wipe --> Drift
```

<details>
<summary><b>🧠 Inspect Drift Tables & Smart Cross-Entity Invalidation Matrix</b></summary>

<br />

### Local Drift Tables (`lib/Core/Database/tables.dart`)
| Table | Primary Key | Indexes | Purpose |
| :--- | :--- | :--- | :--- |
| `CacheMetadata` | `cacheKey` | `entityType`, `(entityType, scopeId)` | Tracks per-scope validity, version, and timestamps (handles empty lists cleanly). |
| `CachedProfiles` | `id` | — | Persists the logged-in owner & restaurant profile (`UserModel`). |
| `CachedCategories` | `id` | `menuId` | Stores menu categories, visibility, and live `itemsCount`. |
| `CachedItems` | `id` | `categoryId`, `restaurantId` | Stores menu items (`imageUrls`, `ingredients`, discounts with expiry stripping on read). |
| `CachedOffers` | `id` (`int`) | `menuId` | Stores promotional offers including lossless embedded `List<ItemModel>` JSON. |
| `CachedBanners` | `id` | `menuId` | Stores promotional banners and filters active non-expired banners locally for Home. |
| `CachedComments` | `id` | `restaurantId`, `(restaurantId, rating)` | Stores customer reviews (`reviewerName`, `userPhone`, `rating`, `comment`, `createdAt`) with cached pagination & rating summary. |

### Cross-Entity Sync & Invalidation Rules (`lib/Core/Database/cache_manager.dart`)
| Trigger | Drift & Repository Action |
| :--- | :--- |
| **Add / Delete Item** | Upserts/deletes row in `CachedItems` + atomically adjusts parent category `itemsCount` (`+1` / `-1`) in `CachedCategories` & `CategoryRepo` stream + refreshes `HomeCubit` Top 5 + invalidates `offers` on delete. |
| **Update Item / Discount** | Upserts row in `CachedItems` + directly updates matching embedded `ItemModel` snapshots inside `CachedOffers` (zero refetch on Offers!). |
| **Delete Category** | Cascades to delete that category's rows in `CachedItems`, clears `items:cat:<id>`, invalidates `items:all` & `offers`, while keeping untouched categories valid. |
| **Fetch `allItems` (Home Top 5 / Leaderboard / Pickers)** | Populates `CachedItems` once and automatically satisfies `ItemsView` per-category reads, `HomeRepo.getTop5Items`, `TopItemsView`, `OfferCubit.getAllItems`, and `BannerRepo.getMenuItems`. |
| **Add / Edit / Delete / Toggle Banner** | Updates `CachedBanners` directly and notifies `HomeCubit` to refresh the Active Banners carousel straight from Drift. |
| **Remote Change (Realtime)** | Subscribes to `categories`, `menu_items`, `offers`, `banners`, `users`, and `restaurants` (ignoring own writes within a `2.5s` echo window) and invalidates only the affected scope. |
| **Sign Out / Null Session / Account Switch** | Stops Realtime channel, clears all 6 Drift tables in a transaction, runs `VACUUM`, and resets all singleton repository caches (`CategoryRepo`, `ItemsRepo`, `OffersRepo`, `BannerRepo`, `WebsiteCustomizeRepo`). |

</details>

---

## 🗄️ Supabase Backend & Security

- **Row-Level Security (RLS)** enabled across all **17 `public` tables**, isolating each restaurant owner strictly to their own data.
- **Hardened RPCs**: All `SECURITY DEFINER` RPCs enforce `auth.uid()` ownership checks and locked `search_path`; standard menu management RPCs run as `SECURITY INVOKER`.
- **Indexed Foreign Keys**: All foreign key relationships are indexed for fast joins and analytics aggregations.

<details>
<summary><b>📋 View Core Supabase Tables & RPC Functions</b></summary>

<br />

### Main Tables
- **Identity & Business**: `users`, `restaurants`, `menus`, `menu_theme`, `otp_codes`
- **Catalog & Promotions**: `categories`, `menu_items`, `offers`, `offer_items`, `banners`
- **Engagement & Ops**: `events`, `comments`, `versions`, `maintenance`

### Key RPC Functions
| Category | RPC Functions |
| :--- | :--- |
| **Auth & Profile** | `user_login`, `complete_signup` (with `p_opens_at`, `p_closes_at`), `update_profile` |
| **Menu & Offers** | `get_categories`, `add_category`, `update_category`, `get_items`, `add_item`, `update_item`, `get_offers`, `add_offer`, `update_offer` |
| **Banners & Analytics** | `get_active_banners`, `add_banner`, `update_banner`, `get_restaurant_analytics` |

For detailed schema notes, see [ai/db.md](ai/db.md).

</details>

---

## 🏗️ Project Architecture

RestoQR follows a **Feature-First Layered Architecture** (`Views` → `View Model (BLoC/Cubit)` → `Repo` → `Core/Database (Drift)` + `Core/Services (Supabase)`).

<details>
<summary><b>📂 Explore Full Folder Structure</b></summary>

```text
lib/
├── main.dart                                # App bootstrap, HydratedBloc, Supabase, CacheManager auth hook, Sentry
├── Core/
│   ├── Base State/                          # Base state primitives
│   ├── Cubit/                               # AppCubit (theme, locale, maintenance), SafeCubit mixin
│   ├── Database/                            # Drift SQLite smart caching layer
│   │   ├── app_database.dart                # @DriftDatabase, WAL setup, atomic transactions & DAOs
│   │   ├── app_database.g.dart              # Generated Drift code
│   │   ├── cache_keys.dart                  # Typed entity & scope keys
│   │   ├── cache_manager.dart               # Coalescing, write-through cascades, Realtime & auth hooks
│   │   ├── converters.dart                  # JSON TypeConverters (StringList, OfferItems)
│   │   ├── mappers.dart                     # Drift row <-> domain model mappers
│   │   └── tables.dart                      # 6 indexed Drift table definitions
│   ├── Dialogs/                             # GeneralDialog, DialogCancelButton
│   ├── Models/                              # AppException, AppSettings, UserModel, NotificationSettings
│   ├── Services/                            # SupabaseAuth, SupabaseDb, SupabaseRpc, SupabaseFunction, Storage, Image, Gallery, Print
│   ├── Utils/                               # Responsive, AppTheme, AppText, AppDialogs, Either, ImageCompress, Navigation, Toast, Assets
│   ├── Views/                               # AppCrashView, MaintenanceView
│   └── Widgets/                             # CustomDialog, CustomContainer, CustomSwitchTile, UniversalImage, EmptyStateWidget
├── Feature/
│   ├── Auth/                                # Login, 2-step Sign-up (Business hours + Mapbox), OTP, Change/Forgot Password
│   ├── Home/                                # HomePage, AnalyticsOverview & AnalyticsDetails, TopItems, CustomerReviews
│   ├── Menu/                                # MyMenuPage, Categories, ItemsView, ItemControlMenu, OffersView, OfferControlMenu
│   ├── Onboarding/                          # 5-step onboarding carousel
│   ├── Qr/                                  # QR Code Studio, Save/Share/Print sheet
│   ├── Settings/                            # ProfilePage, ProfileSettings, Language selector, DarkModeToggle, LogoutButton
│   ├── Splash/                              # Animated SplashView & UpdateDialog
│   └── Website/                             # WebsiteCustomizationPage, flex_color_picker previews & Promotional Banners
├── l10n/                                    # 7 ARB translation files (en, ar, de, es, fr, ja, zh)
└── generated/                               # Generated intl localization delegates

test/
└── core/database/
    └── drift_cache_test.dart                # In-memory NativeDatabase.memory() unit tests for Drift caching
```

</details>

---

## 🔧 Tech Stack

<details open>
<summary><b>📦 Core Packages & Versions (synced with <code>pubspec.yaml</code>)</b></summary>

<br />

| Layer | Packages |
| :--- | :--- |
| **Framework & UI** | `flutter` (SDK `^3.11.0`), `material_ui: ^1.11.1`, `cupertino_ui`, `persistent_bottom_nav_bar: ^6.2.1`, `flex_color_picker: ^4.0.0`, `skeletonizer: ^3.0.0`, `flutter_animate: ^4.5.2`, `flutter_svg: ^2.5.0`, `pinput: ^7.0.0`, `toastification: ^3.2.2`, `font_awesome_flutter: ^11.0.0` |
| **State Management** | `flutter_bloc: ^9.1.1`, `hydrated_bloc: ^11.0.0`, custom `Either` functional error handling (`lib/Core/Utils/either.dart`) |
| **Local Database & Caching** | `drift: ^2.36.0`, `drift_flutter: ^0.3.1`, `drift_dev: ^2.36.0`, `build_runner: ^2.17.1`, `cached_network_image: ^4.0.7` |
| **Backend & Monitoring** | `supabase_flutter: ^2.18.3`, `sentry_flutter: ^10.7.0`, `sentry_dart_plugin: ^3.6.0` |
| **Maps & Location** | `mapbox_maps_flutter: ^3.36.1`, `geolocator: ^14.2.0`, `flutter_intl_phone_field: ^1.0.0` |
| **QR, Media & Export** | `qr_flutter: ^4.1.0`, `pdf: ^3.13.1`, `printing: ^5.15.1`, `image_picker: ^1.2.4`, `flutter_image_compress: ^2.5.1`, `gal: ^3.0.1`, `share_plus: ^13.3.1`, `url_launcher: ^6.3.3` |
| **Localization & Platform** | `intl: ^0.20.3`, `flutter_localizations`, `path_provider: ^2.1.6`, `package_info_plus: ^10.2.2`, `permission_handler: ^13.1.1` |

</details>

---

## 🌍 Localization — 7 Languages

All UI strings, repository/cubit error messages (`AppException`), validation messages, crash/maintenance views, dialogs, and formatted numbers support instant in-app language switching without restart:

| Code | Language | Direction | ARB File |
| :---: | :--- | :---: | :--- |
| `en` | English | LTR | `lib/l10n/intl_en.arb` |
| `ar` | العربية (Arabic) | **RTL** | `lib/l10n/intl_ar.arb` |
| `de` | Deutsch (German) | LTR | `lib/l10n/intl_de.arb` |
| `es` | Español (Spanish) | LTR | `lib/l10n/intl_es.arb` |
| `fr` | Français (French) | LTR | `lib/l10n/intl_fr.arb` |
| `ja` | 日本語 (Japanese) | LTR | `lib/l10n/intl_ja.arb` |
| `zh` | 中文 (Chinese) | LTR | `lib/l10n/intl_zh.arb` |

---

## 🚀 Getting Started

### Prerequisites
- **Flutter SDK** (`Dart ^3.11.0`)
- **Android Studio / SDK** (API 21+) or **Xcode** (iOS 11.0+)

### Setup & Run
```bash
# 1. Install dependencies
flutter pub get

# 2. Generate Drift database code
dart run build_runner build

# 3. Generate localization delegates (if ARB files changed)
flutter pub run intl_utils:generate

# 4. Run on a connected device or emulator
flutter run
```

### Verification & Testing Commands
```bash
# Static analysis
flutter analyze

# Run Drift in-memory cache unit tests
flutter test test/core/database/drift_cache_test.dart

# Run full test suite
flutter test

# Production builds
flutter build appbundle
flutter build ios
```

---

<div align="center">
  <sub>Private & proprietary — Built with Flutter, Drift SQLite, and Supabase.</sub>
</div>
