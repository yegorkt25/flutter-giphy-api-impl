# GIPHY GIF Browser

A Flutter app for browsing and searching GIFs from the [GIPHY API](https://developers.giphy.com/). It targets **iOS** and **Android**, uses **BLoC** for state management, and follows a **feature-first** layout with a reusable API client package.

**Flutter version:** 3.44.0 (stable)  
**Dart SDK:** ^3.12.0 (see [`pubspec.yaml`](pubspec.yaml))

Verify your environment:

```bash
flutter --version
```

## Capabilities

### Trending

- Loads trending GIFs when you open the **Trending** tab.
- Displays results in a responsive masonry grid (2–4 columns depending on screen width).
- **Infinite scroll**: fetches the next page when you scroll near the bottom.
- Tap a GIF to open its detail screen.

### Search

- **Debounced auto-search** (400 ms): requests run after you stop typing, without tapping a search button.
- Empty field shows a **SearchPlaceholder** (“Type in query to search GIFs” with animated dots).
- Non-empty queries show a loading indicator, then results or a “No results found” message.
- Same grid layout and **pagination on scroll** as Trending.
- Offline and API errors show a retryable error view.

### GIF details

- Full-screen detail page with preview, title, rating, and metadata.
- **Portrait**: preview above metadata.
- **Landscape**: preview and metadata side by side.
- Loading and error states with retry.

### Cross-cutting behavior

- **Network awareness**: global offline banner when connectivity is lost; blocs and repositories guard requests before calling the API.
- **Error handling**: consistent `NetworkErrorView` with retry on list and detail screens.
- **State restoration**: scroll positions and navigation use restoration IDs where applicable.

## Architecture

The app splits into three layers: **UI features**, **app shell**, and the **`giphy_client`** package.

### Feature-first layout

Each feature owns its presentation and data layers:

| Feature | Role |
|---------|------|
| [`lib/features/trending/`](lib/features/trending/) | Trending feed tab |
| [`lib/features/search/`](lib/features/search/) | Search tab, debounced queries, pagination |
| [`lib/features/gif_details/`](lib/features/gif_details/) | Detail screen; navigation via `GifDetailsNavigation` |
| [`lib/features/gif_grid/`](lib/features/gif_grid/) | Shared masonry grid and tile widgets |
| [`lib/features/search_placeholder/`](lib/features/search_placeholder/) | Reusable empty-search UI (no BLoC dependency) |

### App shell (`lib/app/`)

| Area | Responsibility |
|------|----------------|
| [`di/injector.dart`](lib/app/di/injector.dart) | **get_it** registration: `GiphyClient`, repositories, blocs, cubits |
| [`navigation/`](lib/app/navigation/) | Tab routing (`NavigationCubit`, `AppRouter`, `HomePage`) |
| [`network/`](lib/app/network/) | Connectivity service, `NetworkCubit`, offline banner, `NetworkErrorView` |
| [`tabs/presentation/home_page.dart`](lib/app/tabs/presentation/home_page.dart) | Tab bar over Trending + Search |

### Navigation pattern

- **Tabs**: `HomePage` + `NavigationCubit` sync tab index with `AppRoute`.
- **Details**: [`GifDetailsNavigation.open`](lib/features/gif_details/presentation/gif_details_navigation.dart) pushes a route and provides `GifDetailsBloc`—keeps navigation out of grid widgets.

### `giphy_client` package

[`packages/giphy_client/`](packages/giphy_client/) is a pure Dart client around GIPHY’s REST API (Dio, typed models, `ApiResult` / `ApiError`). The Flutter app depends on it via a path dependency; unit tests live in that package.

## Tech stack

- **Flutter** (iOS & Android)
- **flutter_bloc** — feature blocs and app cubits
- **get_it** — dependency injection
- **connectivity_plus** — network status
- **flutter_staggered_grid_view** — masonry GIF grid
- **flutter_dotenv** — API key from `.env`
- **giphy_client** (local package) — API access

## Project structure

```
lib/
├── main.dart                 # Entry: .env, DI, runApp
├── app/                      # Shell: DI, navigation, network
└── features/
    ├── trending/
    ├── search/
    ├── gif_details/
    ├── gif_grid/
    └── search_placeholder/

packages/
└── giphy_client/             # API client + unit tests
```

## Getting started

### Prerequisites

- **Flutter 3.44.0** (stable channel recommended)
- **Dart** ^3.12.0 (bundled with the Flutter SDK above)
- A [GIPHY API key](https://developers.giphy.com/dashboard/)

### Setup

1. Clone the repository and open the project root.
2. Create a `.env` file in the project root:

   ```
   GIPHY_API_KEY=your_api_key_here
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run the app:

   ```bash
   flutter run
   ```

## Running tests

**giphy_client** (package unit tests):

```bash
cd packages/giphy_client
dart pub get
dart test
```

Verbose output:

```bash
dart test --reporter expanded
```

The main Flutter app does not include widget/bloc tests yet; coverage is focused on the API client layer.
