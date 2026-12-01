# WicketVerse — Android Cricket Game

**Version:** 0.1.0 · **Platform:** Android · **Language:** Kotlin · **UI:** Jetpack Compose · **Gameplay:** Native Compose Canvas renderer

WicketVerse is being built as a cricket game first. The live-match viewport is a dedicated 2D ground renderer; the app is not a scorekeeping dashboard with a cricket skin.

## What is playable in this first build

### 1. Interactive Cricket
- A two-innings, short-format match with configurable 1, 2, 3, 5, 10 or 20 overs per innings.
- Timing-based batting: start a delivery, read its approach and choose defence, drive, cut, pull, sweep or loft.
- Swipe gestures on the ground map to a shot family and are evaluated against the delivery timing window.
- A second-innings bowling role with pace, yorker, bouncer, swing, slower-ball and spin choices.
- Selectable bowler at the start of an over.
- A custom 2D ground with an animated ball, articulated batter/bowler/keeper figures and fielders that move toward a hit.

### 2. Match Simulation
- A seeded delivery resolver considers player attributes, batting intent, bowling skill and delivery context.
- Ordinary play can produce wides and no-balls; free-hit state carries through illegal deliveries.
- Step one ball at a time, simulate an over, or watch the full match run automatically.
- Simulation uses the same score engine as interactive play and manual scoring.

### 3. Classic Scorer
- One-touch scoring for 0–6 runs, wicket, wide, no-ball, bye, leg bye and penalty runs.
- Dismissal selection, dismissed-batter selection, optional fielder selection, extras breakdown, batting and bowling figures.
- Undo and redo reconstruct the innings from its delivery history, including bowler changes.
- Extra-entry controls let the scorer select wide totals, bye/leg-bye runs and batter runs from a no-ball.
- Non-standard scenarios are possible within the configured overs/wicket limit; six sixes and ten wickets in ten legal balls are supported by the engine.

### Shared cricket rules engine
- Legal-ball and over notation, strike rotation, end-of-over rotation and target completion.
- Wides and no-balls do not consume legal deliveries; mandatory penalties are accounted for.
- Byes and leg byes count to the innings but not to bowler concessions.
- Bowler wicket attribution distinguishes credited dismissals from run-outs and retired-out events.
- No-balls activate a free hit; the next legal delivery consumes it, and prohibited dismissals are rejected.
- Event log replay supports scorer undo/redo and reproducible match reconstruction.

### Personalisation
- Three complete visual palettes: Midnight Arena, Retro Arcade and Royal Cricket.
- Quick Match starts an interactive match using the saved team names and overs without opening setup.
- English and a Sanskrit-oriented Devanagari Hindi interface for the core match flow.
- Team names, default overs, language and theme are stored locally.
- The app requests no network permissions and core gameplay is offline-first.

## What is intentionally not claimed as complete

This is the **first playable foundation**, not the entire 2,079-line universe specification. The following are future phases, not hidden placeholders:

- Full running-between-wickets controls, dive/throw timing and manual run cancellation.
- Bowling line, length, release timing, fatigue and full field-placement tactics.
- Room-backed match history, career saves, season simulation, tournaments and a procedural cricket world.
- Twenty themes, theme/HUD/control editors, player appearance editor, jersey designer, stadium builder and cosmetics inventory.
- Original sound effects, crowd audio, commentary packs and licensed/commissioned sprite-sheet art.
- Complete Hindi coverage for every future screen and a reviewed, frozen glossary.
- Poppins Devanagari font asset. This project currently relies on Android's Devanagari-capable system font fallback; no unlicensed font file is bundled.
- Landscape-specific match layout and physical-device gameplay QA.

## Project structure

```text
WicketVerse/
├── app/
│   ├── src/main/java/com/wicketverse/
│   │   ├── core/CricketEngine.kt       # Android-free cricket domain and simulation resolver
│   │   ├── game/GameController.kt      # Match flow, settings and state orchestration
│   │   ├── ui/WicketVerseApp.kt        # Home, live match, scorer, simulation, results, settings
│   │   ├── ui/components/CricketGround.kt # Custom 2D ground and player renderer
│   │   └── ui/theme/GameTheme.kt       # Independent visual themes
│   └── src/test/java/com/wicketverse/core/
├── docs/
├── tools/WicketVerseCoreTests.jar     # Standalone JVM regression harness
└── .github/workflows/android.yml      # CI test + APK build
```

## Play guide

- **Quick Match:** starts an interactive match using the saved setup. The first innings is batting; the chase is the bowling innings.
- **Interactive batting:** tap **Start Delivery**, then tap a shot before the ball arrives. Swipe on the ground to choose a shot family. Missing the timing window resolves as a missed/defensive attempt.
- **Interactive bowling:** in the chase, choose an eligible bowler at the start of an over, select pace, yorker, bouncer, swing, slower ball or spin, then bowl. Wides and no-balls can occur; the scoreboard marks a pending free hit.
- **Simulation:** use Next Ball, Sim Over or Simulate Full Match. The ball and players animate while the shared engine applies the result.
- **Classic Scorer:** enter 0–6, choose a wicket and dismissed batter, record extras, and use Undo/Redo to correct the innings. No-ball entry separates batter runs from the mandatory one-run penalty.

## Build on Windows

Requirements:
- Android Studio with Android SDK Platform 36 and Build Tools 36 installed.
- JDK 17 or newer (the project targets Java 17 bytecode).
- Internet access for the first Gradle/dependency resolution.

From PowerShell in the project directory:

```powershell
.\build.ps1
```

Or run the tasks directly:

```powershell
.\gradlew.bat :app:testDebugUnitTest :app:assembleDebug
```

The expected APK output is:

```text
app\build\outputs\apk\debug\app-debug.apk
```

The included Gradle bootstrap scripts download the pinned Gradle 8.13 distribution on first use. Android dependencies are resolved from Google's Maven repository and Maven Central. The GitHub Actions workflow does the same in a hosted Android build environment and uploads the APK as a workflow artifact.

## Run the standalone cricket-engine checks

The pure Kotlin cricket engine can be exercised without Android Studio:

```powershell
java -jar .\tools\WicketVerseCoreTests.jar
```

The JUnit tests are also under `app/src/test` and run with `:app:testDebugUnitTest`.

## Important build note

The work environment used to author this project had Java and Kotlin but **did not have an Android SDK, Android build tools, Gradle, or network resolution access**. The pure Kotlin engine was compiled and executed here; thirteen grouped regression checks passed. The Android application source and build workflow have been prepared, but an Android APK was **not** assembled or manually tested in this environment. The first Android Studio/CI build is the required next verification step; do not treat a successful JVM engine test as an APK build or device test.
