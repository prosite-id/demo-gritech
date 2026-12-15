# demo-gritech

| Folder | Stack | Versi | Jalankan |
|---|---|---|---|
| `backend/` | Go, `net/http` (stdlib), slog | Go 1.27 | `make run` (port 8080) · `make test` |
| `frontend/` | React, TypeScript, Vite, Tailwind CSS, TanStack Query, React Router | React 19.3, Vite 8, Tailwind 4.3 | `npm i && npm run dev` (port 5173, proxy `/api` → 8080) |
| `mobile-android/` | Kotlin, Jetpack Compose, Material 3 | AGP 9.5, Kotlin 2.5, Compose BOM 2026.12, compileSdk 37.1 | `./gradlew :app:assembleDebug` |
| `mobile-ios/` | Swift, SwiftUI | Swift 6, iOS 26 | `xcodegen generate` lalu buka `Gritech.xcodeproj` |

Semua klien memanggil `GET /api/health` di backend. Emulator Android memakai `10.0.2.2:8080`, simulator iOS memakai `localhost:8080`.

Catatan: `mobile-android/local.properties` (path SDK) tidak di-commit; Android Studio membuatnya otomatis.
