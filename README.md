# Notice Board

A Flutter notice board for students: browse notices, filter them, and mark them as read, with a fast, optimistic UI that copes with a slow or failing network. It ships in English and Bangla, in light and dark mode.

Built as the Ten Minute School take-home assignment.

| Splash | Loading | Notices | Bangla | Dark + Bangla |
| :---: | :---: | :---: | :---: | :---: |
| <img src="docs/screenshots/01-splash.png" width="170"> | <img src="docs/screenshots/02-loading.png" width="170"> | <img src="docs/screenshots/03-list.png" width="170"> | <img src="docs/screenshots/04-bangla.png" width="170"> | <img src="docs/screenshots/05-dark-bangla.png" width="170"> |

## Features

- **Notice list** with 12 mock notices, newest first, each with a category (Classes, Exams, General), time, and a clear unread look (dot, "New" pill, bold title, accent edge).
- **Filters**: an All / Unread segmented control with a live unread count, plus topic chips. They combine (for example, unread exams only). A notice you just opened stays in the Unread view until you change filters, so the list does not jump under your finger.
- **Optimistic mark as read**: tapping a card expands it and marks it read immediately. **Mark all as read** does the same for every unread notice. If the save fails, only the affected notices roll back and a snackbar offers **Retry**.
- **Double-tap guard**: repeated taps on the same notice produce one save, not several.
- **Pull to refresh**, a 5-second mock API delay with **shimmer skeletons**, a friendly **error state with Retry**, an **empty state**, and an "all caught up" state for the Unread filter.
- **Attachments**: notices with a link show a **View attachment** button.
- **Read state is saved locally**, so it survives restarts.
- **English and Bangla** with a one-tap EN | বাং switch (Bangla digits and dates included), and light and dark themes that follow the system.
- A short **splash screen**, with the native launch screens set to the same colour so there is no white flash.

## Screens

| Unread filter | Save failed (rolled back) | Error | Empty | Debug switches |
| :---: | :---: | :---: | :---: | :---: |
| <img src="docs/screenshots/06-unread.png" width="170"> | <img src="docs/screenshots/08-save-failed.png" width="170"> | <img src="docs/screenshots/09-error.png" width="170"> | <img src="docs/screenshots/10-empty.png" width="170"> | <img src="docs/screenshots/07-debug-menu.png" width="170"> |

The screenshots come from an iPhone 17 Pro simulator.

## Run it

Requirements: Flutter 3.x with Dart 3.12 or newer.

```bash
flutter pub get
flutter run
```

The generated files (`*.g.dart`, `*.freezed.dart`) are committed, so no code generation is needed to run. If you change a provider or model, regenerate them:

```bash
dart run build_runner build -d
```

Checks:

```bash
dart format .
flutter analyze
flutter test
```

### See every state

There is no real server, so a debug menu (the **⋮** button, debug builds only) triggers each case:

| To see | Do this |
| --- | --- |
| Loading skeleton | Launch the app, or pull to refresh (the mock API waits 5 s) |
| Error with Retry | Turn on **Fail next load**, then pull to refresh |
| Failed save, rollback and Retry snackbar | Turn on **Fail next save**, then open an unread notice |
| Empty state | Turn on **Force empty list**, then pull to refresh |
| Offline error | Switch the device to airplane mode, then pull to refresh (a different message from the server error) |
| Bangla / dark mode | Tap **বাং**, or switch the device appearance |

Read state is stored on the device. To get unread notices back, clear the app data or reinstall.

## How it is built

```
lib/
├── core/            theme (palette, spacing), router, l10n keys, storage, shared widgets
└── features/
    ├── splash/      presentation
    └── notices/
        ├── domain/        Notice, NoticeFailure, NoticeRepository (abstract)
        ├── data/          mock Dio adapter, DTOs, repository implementation, read-state store
        └── presentation/  controller, providers, screen, widgets
```

- **State**: Riverpod with code generation. One `NoticesController` (an `AsyncNotifier`) owns the list; small providers hold the filters, the expanded card, the "recently read" set and the save-failure event.
- **Layers**: presentation talks to the abstract `NoticeRepository` only and never imports the data layer. The concrete repository is wired in `main.dart`.
- **Mock API**: a custom Dio `HttpClientAdapter` answers `GET /notices`, `POST /notices/{id}/read` and `POST /notices/read-all` from `assets/mock/notices.json`, after a 5-second delay. The app code uses a normal Dio client, so swapping in a real server means changing a base URL.
- **Routing**: go_router with `/splash` and `/`.
- **Models**: freezed + json_serializable, with snake_case JSON.
- **Localisation**: easy_localization with `en.json` and `bn.json`. Every user-visible string goes through a generated `AppTextKeys` constant, so there is no hard-coded text.
- **Theme**: the four brand colours only (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`), mixed into a Material `ColorScheme` for light and dark. Spacing and radius come from a theme extension (`context.spacing`), so screens have no magic numbers.

## Key decisions

- **Optimistic updates with exact rollback.** The UI changes first. On failure, only the ids that this action changed are restored, so a failed save never undoes something else the user did meanwhile. The read state is written to disk only after the server confirms.
- **Mark all takes the ids.** `markAllRead` receives the unread ids instead of re-fetching, which avoids an extra 5-second request and makes rollback exact.
- **Retry is explicit.** Automatic provider retries are switched off (`ProviderScope(retry: ...)`) so the error screen appears right away and Retry is the user's choice. The screen shows the skeleton on every load, including a refresh, rather than a stale list.
- **No raw errors on screen.** Failures map to two types (offline, server) and each has a friendly, translated message.
- **Freezed prerelease.** `freezed 4.0.0-dev.3` is used because stable freezed 3.x conflicts with `riverpod_generator 4` (analyzer versions), and the stable freezed 4 needs a newer Dart than the 3.12 toolchain used here. It is pinned in `pubspec.yaml`; move to the stable release when the toolchain allows.
- **One package beyond the brief: `shimmer`.** It is used for the loading skeleton and was approved during development. Everything else is from the required list.
- **Simple over clever.** One screen, a handful of widgets, and no abstraction without a second user.

## Tests

`flutter test` runs 9 controller tests covering: the optimistic unread count, rollback and the failure event, an unrelated notice staying untouched, the double-tap guard, no save for an already-read notice, mark-all rollback of exactly the right ids, Retry from the snackbar event, the Unread filter keeping a just-opened notice, and the category filter combined with Unread.

## What was cut

- **Opening links.** The brief's list has no `url_launcher`, so **View attachment** opens a dialog with the link and a Copy button instead of a browser.
- **Swipe to mark read/unread with undo.** A bonus item that I did not reach.
- **Widget and integration tests.** Only the controller logic is tested. I checked the screens by hand on a simulator and the web build, not with automated UI tests.
- **Full accessibility audit.** The cards, skeleton and controls have semantic labels and the colours were chosen for contrast, but I did not run a screen reader or text-scale pass across every state.
- **Android and a physical device.** I verified on an iPhone simulator and the web build. The Android and iOS launch screens are edited but were not launched on Android.
- **A notice detail screen**, search, and tablet or landscape layouts.
- **Screen recording.** The 30-second recording is not included; the screenshots above stand in for it.

## With more time

- Add widget tests for each state (loading, error, empty, caught up, rollback) and an integration test for the full read flow.
- Add `url_launcher` and open attachments for real, with a safe-link check.
- Swipe to mark read or unread, with an undo snackbar.
- Run a proper accessibility pass: TalkBack and VoiceOver, 200% text scale, and a contrast check in both themes.
- Show a "last updated" time and refresh in the background when the app resumes.
- Paginate the list and replace the mock adapter with a real API behind the same repository interface.

## AI usage

I built this with Claude Code, working phase by phase (scaffold, data, list and states, interaction, polish, docs). The AI wrote most of the code and I steered it with short prompts, reviewed each phase, asked for changes, and ran the app myself. Every prompt I sent is in [AI_PROMPTS.md](AI_PROMPTS.md).

What I checked myself rather than trusting the AI: the exact palette, that presentation never imports the data layer, the rollback behaviour (by forcing a failed save and watching the card revert and the count return), the 5-second skeleton, and the Bangla and dark-mode screens. Places where the AI got it wrong and I caught it are noted in the prompt log, for example a loading view that kept showing the old error, and a filter bug where a notice vanished from the Unread view as soon as it was opened.
