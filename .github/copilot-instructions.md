<!-- Short, focused instructions to help AI coding agents be productive in this Flutter repo -->
# Repository-specific Copilot instructions

This is a small Flutter project that implements a LinkedIn-style Home feed UI. The instructions below are focused, actionable, and reference concrete files so an AI agent can make safe, useful edits quickly.

1) Big-picture architecture
- **App entry:** `lib/main.dart` — `LinkedInApp` (MaterialApp) sets a dark theme and `home: HomeScreen()`.
- **UI layers:** `lib/screen/home_screen.dart` composes the page using `CustomAppBar` and a feed of `PostCard` widgets.
- **Data:** `lib/models/post_model.dart` contains `PostModel` and a static `posts` list used as the app's data source.
- **Widgets:** Reusable components live in `lib/widgets/` — e.g. `custom_app_bar.dart`, `post_card.dart` (also defines `ExpandableText`).

2) Critical flows & how to run
- Install deps: `flutter pub get` (root). The `pubspec.yaml` already lists `assets/images/` under `flutter.assets`.
- Run app (emulator/device): `flutter run` or `flutter run -d <device-id>`.
- Build release APK: `flutter build apk`.
- Run tests: `flutter test`. Note: `test/widget_test.dart` expects `MyApp` but the app class is `LinkedInApp` (test likely outdated). Fix or skip that test when running CI.

3) Project-specific conventions & patterns
- Static sample data: The feed is powered by the in-repo `posts` list (`lib/models/post_model.dart`). To add sample posts, edit that file and add images to `assets/images/`.
- Assets: PNGs live in `assets/images/` and are referenced with `AssetImage('assets/images/...')` across widgets (e.g. `custom_app_bar.dart`, `post_card.dart`). Keep filenames consistent.
- Local UI-only state: `HomeScreen` maintains `currentIndex` (BottomNavigationBar). Post-level interactivity (like expand/collapse) is implemented inside `post_card.dart` (see `ExpandableText` stateful widget).
- Styling: Theme is applied globally in `main.dart` using `ThemeData.dark().copyWith(...)`. Colors are inlined in widgets — prefer reusing values if adding new components.

4) Integration points & native folders
- Platform folders exist (`android/`, `ios/`, `windows/`, `macos/`, `linux/`) for platform builds. Typical native edits (permissions, signing) belong in those directories.
- No backend integration is present — feed data is static. When adding networking, inject a repository/data-provider and replace the `posts` list usage in `HomeScreen` rather than editing UI files directly.

5) Known issues & gotchas (observed)
- Outdated test: `test/widget_test.dart` references `MyApp` but the real app class is `LinkedInApp` in `lib/main.dart` — tests will fail until updated.
- Small UI-only project: changes to `pubspec.yaml` (assets) require running `flutter pub get` before `flutter run` to ensure assets are recognized.

6) Safe-edit guidance and examples
- Add a sample post: update `lib/models/post_model.dart` by appending a `PostModel(...)` entry and add an image to `assets/images/`. Run `flutter pub get` then `flutter run` to verify.
- Modify the app theme: edit `ThemeData` in `lib/main.dart`. Use `copyWith` (current pattern) to keep base dark theme.
- Fix the test quickly: update `test/widget_test.dart` to use `LinkedInApp` instead of `MyApp`.

7) Files to inspect for context when changing behaviour
- `lib/main.dart` — app bootstrap, theme
- `lib/screen/home_screen.dart` — feed composition, navigation state
- `lib/models/post_model.dart` — sample data source
- `lib/widgets/post_card.dart` — post layout, `ExpandableText`
- `lib/widgets/custom_app_bar.dart` — search field and top-bar layout

If any section is unclear or you want the instructions split into separate operation-specific snippets (e.g., CI vs local dev), tell me which part to expand and I will iterate.
