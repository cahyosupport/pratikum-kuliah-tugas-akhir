# Manajemen Tugas Kuliah

Aplikasi manajemen tugas kuliah menggunakan tech stack dari `dwicahyo1512/group-chat`.

## Tech Stack
- **Frontend:** Vue 3, Vue Router, Pinia, `@nuxt/ui`, Tailwind CSS v4, TypeScript, Vite
- **Backend / Edge:** Cloudflare Workers (`wrangler`), Hono, `@hono/zod-validator`, Zod
- **Database:** Drizzle ORM + Cloudflare D1 (SQLite)
- **Tooling:** pnpm, oxlint, eslint, oxfmt, vue-tsc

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
