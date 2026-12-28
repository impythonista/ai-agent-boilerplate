
## Project Stack: Mobile Development (Flutter / React Native / Expo / Android)
- **Architecture & State:** Separate UI widgets/components from business logic and API services (use Riverpod/Bloc for Flutter; Zustand/TanStack Query for React Native).
- **Performance & UX:** Use virtualized lists (`ListView.builder` / `FlashList`), avoid blocking the UI thread, handle offline/loading/error states, and respect safe areas.
- **Verification:** Run `flutter analyze && flutter test` (Flutter) or `npm run lint && npx tsc --noEmit` (React Native/Expo) before completing tasks.
