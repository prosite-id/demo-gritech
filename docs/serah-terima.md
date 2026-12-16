# Catatan Serah Terima

## Struktur repo

Lihat `README.md` untuk stack dan perintah menjalankan tiap folder (`backend/`, `frontend/`, `mobile-android/`, `mobile-ios/`). `prototipe/` berisi prototipe HTML.

## Status saat ini

- Baru kerangka awal: klien memanggil `GET /api/health`. Fitur pada `panduan-pengguna.md` adalah target, belum seluruhnya diimplementasikan.
- Frontend: halaman `Home` dan `NotFound`, TanStack Query, React Router.

## Pemeriksaan sebelum rilis

- Backend: `cd backend && go vet ./... && go test ./...`
- Frontend: `cd frontend && npm ci && npm run lint && npm run build`
- CI membaca `.prosite/ci.json`; `package.json` dan `go.mod` di akar hanya penanda stack, jangan tambah dependensi di sana.

## Keputusan yang perlu diingat

- Freelancer tidak boleh melihat harga/keuangan; pembatasan harus ditegakkan di backend, bukan hanya disembunyikan di UI.
- Revisi gratis maksimal 2 per tugas; pembayaran DP 50% / pelunasan 50%.
- Secret dibaca dari environment dan nama variabelnya didokumentasikan di `.env.example` (tanpa nilai).

## Agenda sesi serah terima

1. Demo alur dari permintaan masuk sampai proyek ditutup per peran.
2. Tinjau struktur repo dan cara menjalankan lokal.
3. Bahas fitur yang belum dibangun dan prioritasnya.
4. Serahkan akses repo, hosting, dan kredensial lewat kanal aman (bukan di repo).
