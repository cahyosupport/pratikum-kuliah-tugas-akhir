# DESIGN.md — Spec FigCraft TugasKu (Fase 1–3 + Auth)

> Sumber: spec desain 25 layar (FigCraft, tema terkunci **Botanical Sage** — sudah di-lock di `design-system/tugasku/`).
> Ini *north star* visual — bukan tugas harian. Urutan kerja tetap ikut roadmap Fase 1–3 di README.md.

---

## 00 · Overview (Botanical Sage)

- Layar ringkas Mobile (Light/Dark), Kalender, Desktop max-w-4xl (Light/Dark)

## 01 · Auth — 5 layar

1. Login
2. Registrasi + semester
3. Lupa Password
4. Status "email terkirim"
5. Atur Ulang Password
6. Desktop Login Split View

## 02 · Alur Utama (Fase 1–3) — 6 layar mobile panjang

1. Beranda & Daftar Tugas
2. Tambah & Edit Tugas *(sesuai worker/schema.ts)*
3. Detail & Catatan Kuliah
4. Mata Kuliah & Catatan
5. Kalender & Feed .ics
6. Integrasi PWA, Bot & Widget

## 03 · Detail Fitur & Validasi — 6 layar lanjutan

1. Detail 1 Matkul
2. Filter & Urutkan Sheet
3. Validasi Error Form
4. Setup Bot Telegram & Cron
5. PWA Install & Galeri Widget
6. Profil & Pengaturan Akun

## 04 · States — 4 layar

1. Empty & Filter Kosong
2. Konfirmasi Hapus & Undo Toast
3. Offline & Loading Skeleton
4. Sheet Tambah Matkul

## 05 · Desktop (max-w-4xl) — 4 layar

1. Beranda + Detail Drawer
2. Modal Tambah Tugas
3. Matkul & Kalender .ics
4. Integrasi, Bot & Widget (Dark)

---

## Mapping ke Roadmap (README.md)

| Spec | Fase | Catatan |
|---|---|---|
| 00 Overview | referensi tema | pakai `design-system/tugasku/tokens.css` |
| 01 Auth | **belum ada di roadmap** | lihat keputusan #1 |
| 02.1–02.4 (Tugas, Catatan, Matkul) | Fase 1 | inti tugas akhir |
| 02.5 (.ics), 02.6 (Integrasi), 03.4 (Bot), 05.3–05.4 | Fase 2 | .ics, widget endpoint, notif |
| 03.5–03.6 (PWA Install, Profil) | Fase 1–2 | |
| 04 States | sepanjang Fase 1 | jangan ditunda ke akhir |
| 05 Desktop | Fase 1 | max-w-4xl, Tailwind responsive |

## ⚠️ Keputusan terbuka (sebelum Fase 1 dimulai)

1. **Auth belum ada di roadmap tapi ada di spec (5 layar).** `worker/schema.ts` baru punya tabel `tasks` — belum ada `users`. Untuk tugas akhir, auth biasanya wajib dinilai. Tambahan yang dibutuhkan:
   - tabel `users` (id, email, password_hash, name, semester, created_at)
   - endpoint `/api/auth/register|login` + JWT (`hono/jwt`, bawaan Hono)
   - kolom `user_id` di `tasks` (multi-user)
   - reset password butuh email terkirim → kalau tak mau setup SMTP, layar 01.3–01.5 bisa diganti alur "reset tanpa email" (security question / token via admin) atau dijadikan mock untuk demo
2. **Notif: Web Push vs Bot Telegram/WhatsApp.** README Fase 2 menulis "dan/atau" — pilih SATU. Web Push = tanpa server tambahan, VAPID gratis. Bot Telegram = butuh bot token + webhook, tapi demo-nya lebih "wow". Putuskan sebelum Fase 2.
3. **Mata kuliah: tabel vs teks.** Spec punya layar "Detail 1 Matkul" + "Sheet Tambah Matkul" — itu butuh tabel `courses` terpisah, bukan kolom teks `course` di `tasks`. Tambah di Fase 1.
4. **Feed .ics** (02.5) = endpoint yang generate file kalender — Fase 2, bukan Fase 1.
