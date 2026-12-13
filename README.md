# Manajemen Tugas Kuliah

Aplikasi manajemen tugas kuliah menggunakan tech stack dari `dwicahyo1512/group-chat`.

## Tech Stack
- **Frontend:** Vue 3, Vue Router, Pinia, `@nuxt/ui`, Tailwind CSS v4, TypeScript, Vite
- **Backend / Edge:** Cloudflare Workers (`wrangler`), Hono, `@hono/zod-validator`, Zod
- **Database:** Drizzle ORM + Cloudflare D1 (SQLite)
- **Tooling:** pnpm, oxlint, eslint, oxfmt, vue-tsc

## Roadmap Fitur (Coming Soon)

### Fase 1 — Core Web (Ringan)
- 🟢 **Manajemen Tugas & Catatan Kuliah:** Tambah, edit, hapus, dan tandai status tugas (`todo`, `in_progress`, `done`) per mata kuliah beserta deadline.
- 🟡 **PWA & Offline Cache:** Akses catatan super cepat dari Home Screen HP dengan cache lokal dan App Shortcuts (*Tambah Tugas* / *Tugas Hari Ini*).

### Fase 2 — Integrasi & Notifikasi (Menengah)
- 🟡 **Calendar Feed (`.ics`):** Sinkronisasi otomatis deadline tugas ke Google Calendar / Apple Calendar sehingga tampil di widget kalender bawaan HP.
- 🟡 **Endpoint Ringkasan Widget:** API ringan (`/api/tasks/widget`) untuk sinkronisasi data ke widget pihak ketiga (Android KWGT / iOS Scriptable).
- 🟠 **Pengingat Otomatis:** Notifikasi pengingat deadline lewat **Web Push Notification** (Cloudflare Cron Triggers) dan/atau integrasi **Bot Telegram / WhatsApp**.

### Fase 3 — Native Mobile (Paling Kompleks)
- 🔴 **Home Screen Widget (Capacitor):** Widget asli di Home Screen HP — *fitur tersulit karena tidak bisa murni web/HTML; harus membungkus aplikasi dengan Capacitor serta menulis kode native Android (Kotlin/Jetpack Glance) & iOS (Swift/WidgetKit).*

## Perintah Utama
```bash
pnpm dev              # Menjalankan dev server (Vite + Cloudflare Worker)
pnpm cf-typegen       # Generate tipe Cloudflare.Env (worker-configuration.d.ts)
pnpm db:generate      # Generate migrasi Drizzle dari worker/schema.ts
pnpm db:migrate:local # Terapkan migrasi ke D1 lokal
pnpm type-check       # Cek tipe TypeScript (app, node, worker)
pnpm lint             # Jalankan oxlint dan eslint
pnpm build            # Type-check + build produksi
```
