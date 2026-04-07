# OmniGuard Crisis — build-01

This repository contains a Flutter front-end scaffold for an incident/crisis management dashboard inspired by OmniGuard Crisis.

This README is written to support collaborative development between frontend and backend engineers, and to help AI assistants (tools or models) that will be used to accelerate development.

---

## Project structure (important files)

- `lib/main.dart` — main UI scaffold and widgets (StatusBanner, TopStatsRow, TacticalStreamCard, Incident list, Map placeholder, Emergency actions).
- `pubspec.yaml` — Flutter dependencies and assets.
- `assets/images/README.txt` — placeholder folder for the project logo (`assets/images/logo.png`).
- `test/widget_test.dart` — basic widget test updated for the new app.
- Platform folders: `android/ ios/ macos/ windows/ linux/ web/` — Flutter platform projects (keep these in VCS but avoid large binary edits).

---

## Quick start (frontend developer)

Prerequisites:
- Flutter (stable channel, tested with 3.x)
- Chrome for web tests (or an emulator/device for Android)
- Git

Commands:

```powershell
# install deps
flutter pub get

# run in chrome
flutter run -d chrome

# run analyzer
flutter analyze

# run tests
flutter test
```

Notes:
- If you see plugin/symlink warnings on Windows, enable Developer Mode (Settings → Privacy & security → For developers → Developer Mode) before running `flutter pub get`.
- The UI is intentionally scaffolded with placeholders (map, sample incidents). Replace with real data later.

---

## Frontend engineering guidelines

- Keep `lib/main.dart` focused on high-level composition. Break large widgets into smaller files under `lib/src/` when adding features.
- Stateless widgets are preferred where possible. Use `Provider`, `Riverpod`, or `Bloc` for app-wide state rather than lifting state into widgets.
- For theming and design tokens, create `lib/src/theme.dart` and centralize colors, spacing, and typography.
- Add assets under `assets/images/` and register them in `pubspec.yaml` (the repo currently contains a placeholder README for the logo).
- Write widget tests for interaction-critical components (incident actions, emergency buttons, dispatch flows).

---

## Backend engineering guidelines

- The frontend expects a REST/GraphQL backend endpoint to provide:
  - Active incidents stream (paginated) — id, title, severity, timestamp, location
  - Responders list and status (id, name, unit, coordinates, status)
  - Tactical stream / live updates (websocket or server-sent events recommended)
  - Authentication endpoints (JWT or OAuth2)

- Suggested API endpoints (example):
  - `GET /api/incidents?page=1&limit=20`
  - `GET /api/responders`
  - `GET /api/tactical/stream` (or WebSocket at `/ws/tactical`)
  - `POST /api/incidents/{id}/action` — to open/assign/close incidents

- Keep payloads small and include timestamps and idempotency keys for actions.

---

## Integration & data-flow

- For local dev, the frontend can mock API responses using a simple JSON file or a lightweight local server (e.g., `json-server`, `http-server`) until the real backend is available.
- When integrating, prefer WebSockets for tactical live streams; fallback to polling otherwise.

---

## CI / PR guidelines

- Use GitHub Actions to run `flutter analyze` and `flutter test` for PRs.
- Keep PRs small and focused. Include screenshots/GIFs for UI changes.
- Tag reviewers: frontend for layout/UX, backend for API contracts.

---

## AI assistant guidance (for humans and for automated agents)

If you use an AI assistant to help with this repo (code generation, refactors, or bug fixes), the following prompts and pointers will help it be effective:

- Project intent: "Build an incident/crisis management dashboard in Flutter. The UI should be responsive between desktop (Windows) and mobile (Android), show active incidents, a tactical stream, map, and emergency actions."
- Files to inspect first: `lib/main.dart`, `pubspec.yaml`, `test/widget_test.dart`.
- Coding constraints:
  - Prefer small, testable widgets.
  - Do not modify platform-specific native code unless asked.
  - Avoid adding heavyweight dependencies without reviewing compatibility (Flutter/Dart SDK versions).
- Useful automated tasks for an AI to perform:
  - Extract large widgets into separate files under `lib/src/` and add tests.
  - Generate API client code based on a provided OpenAPI schema.
  - Add CI pipeline that runs `flutter analyze` and `flutter test` on PR.
  - Create mock JSON fixtures for local development.

Suggested AI prompt template for future use:

"You are a Flutter engineer. Load `lib/main.dart` and implement X using the project's theme and coding patterns. Keep changes minimal and add tests. If you need to add a package, update `pubspec.yaml` and explain potential SDK compatibility issues."

---

## Developer checklist before merging UI changes

- [ ] UI compiles and runs on Chrome and Android emulators.
- [ ] `flutter analyze` passes with no errors.
- [ ] Widget tests cover new interactive components.
- [ ] API contracts are documented and mocked for frontend work.

---

## How to contribute

1. Fork the repo and create a feature branch: `feature/<short-description>`.
2. Run the app locally and verify your changes.
3. Add tests where applicable.
4. Submit a PR with screenshots and a concise description.

---

## Contact

- Repository owner: https://github.com/HyperPenetrator

---

Thank you — let's build something useful and safe. If you'd like, I can add a `CONTRIBUTING.md`, a GitHub Actions CI manifest, and split the large `main.dart` into multiple files next.