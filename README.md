# parso-cadence-core

The Cadence (Cladiron) workout engine as a Swift package: coaching, planning,
assessments, cardio math, citations, data portability and the phone and Watch
feature logic. Spun off from `parso-workout-ios-app` (frozen) at commit
`0fe868ed37f6599d6853f088e9045780d7feccb8` so other Parso apps can reuse it by URL.

| Product | Platforms | Notes |
|---|---|---|
| `CadencePlanning` | all, Foundation only | planning domain |
| `CadenceCore` | iOS, watchOS, macOS | engine; bundles exercise names, no images |
| `CadencePortability` | iOS, watchOS, macOS | FIT / import / export |
| `CadenceFeatures`, `CadenceWorkoutFeatures`, `CadencePhoneFeatures` | iOS, watchOS | headless app logic; phone features pull in the yoga photos |
| `CadenceFixtures` | all | deterministic seed catalog for previews and tests |

Data and pictures live in their own packages, so apps pick what to ship:

- [free-exercise-db-plusplus](https://github.com/johnarleyburns/free-exercise-db-plusplus): exercises, training engine and (product `FreeExerciseDBPlusPlusImages`) all 938 photo sets
- [free-yoga-db-plusplus](https://github.com/johnarleyburns/free-yoga-db-plusplus): yoga database (`...Data`) and 340 photos (`...Media`)

Licence: GPL-3.0-or-later. See [CREDITS.md](CREDITS.md) for data credits.

## History

History stays in `parso-workout-ios-app`. This repository starts at an import of its
`CadenceCore/` folder with these changes: the image and yoga-media targets and the
vendored yoga loader were removed (now the data repos' products), and the 92 tests
that read the iOS app's own source files stayed with the app (see `docs/SPIN-OFF.md`).
