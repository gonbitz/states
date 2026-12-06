# Flutter State Management Playground

🌐 **[Live demo](https://gonbitz.github.io/states/)**

![Home screen](img/img.png)

<p>
  <img src="img/page.png" alt="Cubit page with todos, light mode" width="68%">
  <img src="img/mobile-dark.png" alt="ValueNotifier page on mobile, dark mode" width="28%">
</p>

A hands-on comparison of **7 state management approaches** in Flutter, all solving the same Todo app problem. Each approach lives in its own isolated feature folder, and every page shares the exact same UI, so the only thing that changes between them is how state is wired. Open the code side-by-side and compare how each one handles state changes, rebuilds, and lifecycle.

## Approaches covered

| # | Approach | Key mechanism | Rebuild trigger |
|---|---|---|---|
| 1 | `setState` | Local widget state | `setState(() {})` |
| 2 | `ValueNotifier` | Single observable value | `.value =` |
| 3 | `ChangeNotifier` + Provider | Mutable notifier injected via Provider | `notifyListeners()` |
| 4 | RxDart | `BehaviorSubject` stream | `.add(newState)` |
| 5 | Cubit (flutter_bloc) | Immutable state machine | `emit(newState)` |
| 6 | Riverpod | `NotifierProvider` outside the widget tree | `state =` |
| 7 | Signals | Reactive fine-grained primitives | `signal.value =` → `SignalBuilder` |

## What each approach teaches

- **setState**: the baseline. It shows why you quickly need something beyond local widget state.
- **ValueNotifier**: the simplest observable, one step above setState, with no external packages.
- **ChangeNotifier + Provider**: mutable internal state with explicit notifications. It's the most common pattern in mid-size apps.
- **RxDart**: stream-based reactivity, useful when you already work with async data pipelines.
- **Cubit**: enforces immutable state and a single emit point, with good traceability via `BlocObserver`.
- **Riverpod**: state lives outside the widget tree, so you don't need a `BuildContext` to read or write it.
- **Signals**: fine-grained reactivity inspired by SolidJS. Only the `SignalBuilder` that read a signal rebuilds.

## Modern Flutter features used

The app targets **Flutter 3.50 / Dart 3.14** and uses current APIs:

- **`material_ui` and `cupertino_ui` packages**: Material and Cupertino now ship as standalone packages. `package:flutter/material.dart` is deprecated since Flutter 3.47.
- **Dart dot shorthands**: `approach: .cubit`, `padding: const .all(16)`, `mainAxisSize: .min`.
- **Enhanced enums**: `Approach` holds each approach's metadata (title, API, seed color, icon). An exhaustive `switch` maps it to its page.
- **Material 3 theming**: `ColorScheme.fromSeed` per approach, automatic light/dark mode following the system, and the 2024 progress indicator design.
- **Custom typeface, everywhere**: the UI uses [Allo](https://allo.joshpuckett.me) by Josh Puckett, bundled as static OTFs (weights 300–700). Because the font ships inside the app, it renders identically on iOS, Android, macOS, Windows, Linux and the web.
- **Platform page transitions**: predictive back on Android, Cupertino slides on Apple platforms, `FadeForwards` on desktop.
- **Responsive layout**: the home grid goes from 1 to 3 columns, rows size to their content (so large accessibility text never clips), and pages cap their width on wide screens.
- **Small touches**: `Row`/`Column` `spacing`, swipe-to-delete with `Dismissible`, an animated progress summary and strikethrough, and an empty state.

## Project structure

Feature-first layout: each state management approach owns its page and its controller in the same folder.

```
assets/fonts/allo/                          # Allo OTFs + OFL license
lib/
├── core/
│   ├── approach.dart                       # Enhanced enum: metadata for each approach
│   ├── models/
│   │   ├── todo.dart                       # Todo model (Equatable) with unique ids
│   │   └── todo_state.dart                 # Immutable list: added / toggled / removed
│   ├── theme/
│   │   └── app_theme.dart                  # Material 3 theme, Allo font, transitions
│   └── widgets/
│       ├── approach_scaffold.dart          # Shared page chrome + mechanism banner
│       └── todo_widgets.dart               # TodoList, TodoInputBar (stateless about todos)
├── features/
│   ├── set_state/
│   │   └── set_state_page.dart
│   ├── value_notifier/
│   │   ├── todo_value_notifier.dart
│   │   └── value_notifier_page.dart
│   ├── change_notifier/
│   │   ├── todo_change_notifier.dart
│   │   └── change_notifier_page.dart
│   ├── rxdart/
│   │   ├── todo_rx_controller.dart
│   │   └── rxdart_page.dart
│   ├── cubit/
│   │   ├── todo_cubit.dart
│   │   ├── simple_bloc_observer.dart       # Logs every emit to console (debug only)
│   │   └── cubit_page.dart
│   ├── riverpod/
│   │   ├── todo_notifier.dart
│   │   └── riverpod_page.dart
│   └── signals/
│       ├── todo_signals_controller.dart
│       └── signals_page.dart
├── home/
│   └── home_page.dart                      # Entry point: grid of all approaches
└── main.dart
```

## Notable implementation details

- **`TodoState` and `Todo` extend `Equatable`**, which prevents unnecessary rebuilds when state is equal by value.
- **One immutable model, five publishers:** ValueNotifier, RxDart, Cubit, Riverpod and Signals all call the same pure `TodoState.added / toggled / removed` methods. Each controller is a few one-liners, so the only visible difference is how the new state is published (`value =`, `subject.add`, `emit`, `state =`, `signal.value =`).
- **setState and ChangeNotifier mutate a list in place** on purpose, to contrast mutable state plus explicit notification with the immutable approaches.
- **Same lifecycle everywhere:** each page creates its state when opened and disposes it when closed. The Riverpod provider is `autoDispose` to match.
- **`SimpleBlocObserver`** is wired in `main.dart` in debug mode only, to trace every Cubit state change in the console.
- **`ProviderScope`** wraps the entire app at the root, as Riverpod requires.
- All pages share `ApproachScaffold`, `TodoList` and `TodoInputBar`. These widgets never own todos, so only the state wiring differs between pages.
- Unit tests cover `TodoState`. Widget tests drive every approach end to end: add, complete, delete and swipe-to-delete a todo.
- Code is linted with [`very_good_analysis`](https://pub.dev/packages/very_good_analysis).

## Credits

- **Font:** [Allo](https://github.com/joshpuckett/allo) by Josh Puckett, licensed under the [SIL Open Font License 1.1](assets/fonts/allo/OFL.txt). The license is also registered in the app's license page.

## Getting started

```bash
flutter pub get
flutter run            # or: flutter run -d chrome / -d macos
flutter test
```

Pushing to `main` deploys the web build to GitHub Pages through `.github/workflows`.

## Dependencies

```yaml
material_ui: ^1.12.0
cupertino_ui: ^1.1.7
flutter_bloc: ^9.0.0
flutter_riverpod: ^3.5.0
provider: ^6.1.2
rxdart: ^0.28.0
signals_flutter: ^7.1.0
equatable: ^3.0.0
```
