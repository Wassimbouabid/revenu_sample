# Le Revenu — Home Page (Flutter)

Mobile home page for **Le Revenu**, a media outlet specialised in economic and
financial news. Built in Flutter with fictional (fake) data, no backend.

> Brief: imagine and build a modern, elegant mobile home page inspired by the
> editorial universe of [lerevenu.com](https://www.lerevenu.com) — a clear
> information hierarchy, a highlighted lead story, a list of articles, rubriques
> (Bourse, Immobilier, Placements, Fiscalité, Assurance…) and a bottom
> navigation bar.

## Screens & features

- **App bar** — the Le Revenu logo stacked over the current date (localised in
  French), pinned to the top of the feed.
- **Market ticker** — horizontally scrolling indices (CAC 40, DAX, S&P 500, Or,
  Bitcoin) with inline sparklines, colour-coded variation and spoken a11y labels.
- **Rubrique filter** — selectable chips; picking one filters the article list
  in place (with an empty state).
- **À la une** — an **auto-playing**, swipeable banner **carousel** (`PageView`
  with peeking neighbours). It advances every 4 s and loops, resets on manual
  swipe, and pauses when the app is backgrounded or its route is covered.
  Animated page-dot indicators track the position.
- **Dernières actualités** / **Les plus lus** — lazily-built article list and a
  ranked editorial list.
- **Tout voir** — every section header opens a single **generic section page**
  (`SectionArticlesPage`) reused across all sections.
- **Article detail** — the thumbnail flies in as a **`Hero`**; a collapsing
  header fades its image out and pins to a compact brand-red bar; then the body
  and a **horizontal "Sur le même thème" row** with a scroll-driven parallax on
  the images.
- **Premium paywall** — premium articles show the lead plus a faded 3-line
  teaser, then lock the rest behind a "Contenu réservé aux abonnés" card.
- **Custom bottom navigation** — a floating, notched pill with a bubble that
  slides to the active tab; the feed scrolls **underneath** it.
- **Pull-to-refresh**, **skeleton loading** (shimmer placeholders per section on
  first load and every refresh), and an **error state** with retry.

## Architecture

A small, **feature-first** layout. A shared, feature-agnostic design system
lives in `core/`; the single feature lives in `features/news/`, split into the
classic **`domain` / `data` / `presentation`** layers. State is managed with
**Bloc/Cubit** (`flutter_bloc`).

```
lib/
├── main.dart                      # entry point
├── app.dart                       # RepositoryProvider + MaterialApp + theme
├── core/                          # cross-cutting, reusable, no feature imports
│   ├── theme/                     # AppColors, AppTypography, AppSpacing, AppTheme
│   ├── utils/                     # french_date, relative_time, feedback (snackbar)
│   └── widgets/                   # design-system widgets
│       ├── bottom_navigation/     # the custom DSBottomNavigation component
│       └── article_thumbnail.dart + article_thumbnail/painted_thumbnail.dart
└── features/news/
    ├── domain/                    # Article, MarketQuote, NewsCategory (pure Dart)
    ├── data/                      # NewsRepository (interface) + FakeNewsRepository
    └── presentation/
        ├── bloc/                  # HomeBloc, ArticleDetailBloc, NavigationCubit
        ├── news_navigation.dart   # BuildContext push extension (routing)
        ├── home_shell.dart        # tabs + BlocProviders + floating nav overlay
        ├── home_page.dart         # head: HomePage + `part` directives
        ├── home/                  # one sliver-widget per file (parts of home_page)
        ├── article_detail_page.dart   # head: ArticleDetailPage + `part` directives
        ├── article_detail/        # one widget per file (parts of the detail page)
        ├── section_articles_page.dart # generic "Tout voir" list
        └── widgets/               # feature widgets (+ per-widget `part` folders)
```

### The widget-file pattern — one widget per file

Every widget lives in its own small, single-purpose file. Screens that compose
many private sub-widgets keep them **library-private** while still splitting them
across files, using Dart's `part` / `part of`:

- The **head** file (e.g. `home_page.dart`, `article_detail_page.dart`) owns the
  library's `import`s, the public entry widget, and a list of `part` directives.
- Each **part** file holds exactly **one** widget and begins with
  `part of '../<head>.dart';`. It declares no imports of its own — it shares the
  head's imports.

```dart
// home_page.dart  (the "head")
import 'package:flutter/material.dart';
// … other imports …
part 'home/app_bar_sliver.dart';
part 'home/ticker_sliver.dart';
part 'home/latest_section.dart';
// … one part per section …

class HomePage extends StatelessWidget { … }   // public entry point
```

```dart
// home/ticker_sliver.dart  (a "part")
part of '../home_page.dart';

class _TickerSliver extends StatelessWidget { … }   // still private (_)
```

Why this way:

- **Privacy is preserved.** Sub-widgets stay `_Private` — they aren't leaked into
  the feature's public surface just to be moved to another file.
- **Zero churn for callers.** External code and tests still import only the head
  file (`home_page.dart`); nothing else changes.
- **Small, focused files.** `home_page.dart` is a ~45-line head that fans out
  into `home/` (app bar, ticker, chips, highlights, latest, most-read, section
  header, error, empty state, bottom spacer — one file each). The detail page
  fans out into `article_detail/` the same way.

The same convention applies to individual widgets that carry a private helper: a
widget file `foo.dart` puts its private sub-widget in `foo/bar.dart` as a part
(e.g. `market_ticker.dart` → `market_ticker/quote_card.dart`,
`related_article_card.dart` → `related_article_card/parallax_image.dart`).

**What stays together on purpose** (not separate widgets):

- A `State` class with its `StatefulWidget`, and a `CustomPainter` / `FlowDelegate`
  with the sole widget that uses it — these are one inseparable unit.
- **Bloc events and state** — one file per bloc, the standard `flutter_bloc`
  convention.

**Truly reusable widgets** get their own regular (non-`part`) file with a public
name, e.g. `SkeletonBox`, `HorizontalListSection`, `SectionHeader`.

### State management (Bloc + Cubit)

- **`HomeBloc`** — event-driven feed logic. Events: `HomeStarted`,
  `HomeRefreshed`, `HomeRubriqueSelected`. It loads content from the repository
  (`loading → ready`, `→ failure` on error), formats the date via an injected
  clock, and holds it all in an immutable `Equatable` state (`copyWith`,
  `dateLabel`, and derived `visibleArticles` / `allNews` getters).
- **`ArticleDetailBloc`** — owns the detail screen's related list and the
  collapsed-title flag. The page is **stateless**: a `NotificationListener`
  pre-filters scroll offsets and only dispatches an event when the title's
  visibility actually flips.
- **`NavigationCubit`** — a state-only `Cubit<int>` for the selected tab.
- Blocs are provided via `MultiBlocProvider` in `HomeShell`; the shared
  `NewsRepository` is provided by a `RepositoryProvider` **above** `MaterialApp`
  so pushed routes can read it too.

### Minimising rebuilds

The home feed is composed of small widgets, each scoped to exactly the slice of
state it needs via **`BlocSelector`** — not one big `BlocBuilder`. Selecting a
rubrique rebuilds only the chips and the filter-dependent sections; the app bar,
market ticker and scroll shell are untouched. `build` methods stay pure (the date
comes from state, not `DateTime.now()`), and `const` constructors are used
throughout.

### Key decisions

- **Repository behind an interface.** `NewsRepository` is an abstract contract;
  `FakeNewsRepository` provides in-memory data. Swapping in an HTTP source later
  touches only the data layer. Article body text lives in the domain
  (`Article.body`), not in a widget.
- **Centralised navigation.** A `NewsNavigation` extension on `BuildContext`
  (`context.pushArticle(...)`, `context.pushSection(...)`) is the single place
  routing is defined — ready to swap for GoRouter without touching call sites.
- **Single source of visual truth.** Colours, type and spacing live in
  `core/theme`; each rubrique's colour/icon/label lives on the `NewsCategory`
  enum.
- **Asset images with a painted fallback.** `ArticleThumbnail` fades the bundled
  photo in over a rubrique-tinted gradient placeholder and falls back to a
  deterministic `CustomPainter` if an image is missing — so there is never a
  broken image and no network dependency.

### Performance

- Lists use lazy slivers (`SliverList.separated`); the whole feed is one
  `CustomScrollView`.
- Thumbnails and sparklines are wrapped in `RepaintBoundary`; images decode at a
  device-pixel-ratio–aware `cacheWidth` cap.
- The carousel and shimmer animations are driven by single controllers and pause
  when off-screen / backgrounded.

## Running

```bash
flutter pub get
flutter run            # pick an iOS/Android device or emulator
```
