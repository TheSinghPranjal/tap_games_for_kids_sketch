# Tap & Drag Games : Kids

72 hand-drawn, notebook-doodle 2D mini-games for kids, built with Flutter
`CustomPainter` (no image assets, no 3D). The hub has three tabs plus favourites:

| Tab | Games | What |
|---|---|---|
| Tap | 30 | Tap-to-catch games (bubbles, fireworks, peekaboo bunnies, kites...) |
| Drag | 26 | Sorting, matching and building (recycling, shadows, jigsaw, pizza...) |
| Others | 16 | Early learning: shapes, colours, animals, counting, letters, numbers, sizes, feelings, patterns, memory; plus games that mix tapping and dragging |

## Architecture

Layered, with dependencies pointing inward only: screens and UI depend on the
core, the core never depends on Flutter screens, widgets or games.
`test/architecture_test.dart` fails the build if an import crosses a boundary.

```
main.dart            composition root: builds the concrete services, nothing else
  └─ app/            root widget + AppScope (dependency injection for screens)
       └─ screens/   one file per screen (presentation)
            ├─ ui/       reusable sketch widgets, theme, title sign
            ├─ games/    one GameScene per game + catalog.dart
            │    └─ art/ procedural doodle sprites and the pond backdrop
            └─ core/     business logic + engine, no UI
                 ├─ rewards/   RewardService (domain rules) → RewardStore (storage boundary)
                 ├─ settings/  AppSettings (preferences)    → SettingsStore (storage boundary)
                 ├─ audio/     AudioManager (synthesised music and sfx)
                 ├─ engine/    GameScene, GameDefinition/Registry, GameSession, GameCanvas
                 └─ sketch/    pen, ink, paper: the hand-drawn rendering toolkit
```

| Layer | May not import |
|---|---|
| `core/` | `app/`, `screens/`, `ui/`, `games/`, `art/` |
| `art/` | `app/`, `screens/`, `ui/`, `games/`, and `core/` services (rewards, settings, audio) |
| `games/` | `app/`, `screens/`, `ui/` |
| `ui/` | `screens/`, `games/` |
| `app/` | `games/` (games are registered in `main.dart`) |

**Storage boundaries.** Persistence lives behind interfaces (`RewardStore`,
`SettingsStore`). The SharedPreferences implementations are the only code that
touches the device storage; tests use the in-memory ones, and a server-backed
store can be swapped in without touching game or UI code.

## Reward rules

- 1 gem per 20 points, granted at each 20-point milestone (`floor(score / 20)`).
- 3 free rounds per game per local day; then 1 gem per round, charged only after the
  child confirms and the round is persisted. Start requests are idempotent.
- Score events are idempotent per event id; completion is idempotent per round.
- The day never moves backwards, so winding the clock back can't unlock free plays.

## Adding a game

Create a `GameScene` and a `GameDefinition`, then add it to `allGames` in
`lib/games/catalog.dart`. Games never compute gems or play limits themselves.
The tab comes from the interaction type; learning games set
`category: GameCategory.others`.

Most games are a short subclass of a shared template:

| Template | For | A game provides |
|---|---|---|
| `TargetScene` (`target_scene.dart`) | tap things before they go | how targets spawn and move, how they look, what a hit does |
| `SortScene` (`sort_scene.dart`) | drag each item into the right bin | bins, which bin each item belongs in, the item art |
| `SlotScene` (`slot_scene.dart`) | drag pieces into their places | slots (a specific piece, or any), the piece art |
| `QuizScene` (`quiz_scene.dart`) | "find the..." learning questions | the next question and the card pictures; hints and streak bonus are built in |

Fully custom games (e.g. `clean_room.dart`, `memory_match.dart`) extend
`GameScene` directly; drag games override `onDragStart / onDragMove / onDragEnd /
cancelDrag`.

Every game needs a name, goal and how-to line in all four ARB files
(`lib/l10n/app_{en,es,fr,hi}.arb`); `settings_test.dart` fails if one is missing.

## Tests

`flutter test` — layer boundaries (`architecture_test.dart`), reward rules (`reward_service_test.dart`), template rules for the
newer games (`new_games_test.dart`), all scenes simulate/paint and
stop scoring when the round ends (`scene_snapshot_test.dart`; set `SNAPSHOT_DIR` to dump
PNGs), and the hub → intro → play → results flow (`app_flow_test.dart`).

## Release builds

`./scripts/build_release.sh android|ios|all` builds obfuscated, signed release
artifacts. Android signing reads `android/key.properties` (git-ignored); keep the
keystore and the `build/symbols/` output backed up privately.
