# CHECKPOINTS

## CP-01 — 2026-12-01 — Discovery
- Objektif: mempelajari aplikasi lama untuk dibuat ulang.
- Dikerjakan: fetch https://totetalesid-ctrl.github.io/totekas/ -> hanya pembungkus ke URL Apps Script.
  Fetch URL Apps Script ditolak oleh tool (bukan URL dari input pengguna/hasil pencarian); web search
  tidak menemukan halaman terkait.
- File dibuat: PROJECT_STATE.md, CHECKPOINTS.md, HANDOFF.md, DECISIONS.md, TASKS.md, assets/logo_totetales.png
- Perintah/tes: tidak ada kode, tidak ada build/tes.
- Status app: belum ada (kode baru belum ditulis).
- Blocker: kode sumber lama + contoh backup JSON belum tersedia.
- Langkah berikutnya:
  1. Pengguna mengirim kode lama (Code.gs + HTML) dan 1 contoh backup JSON
  2. Petakan fitur & skema JSON -> tulis ke DECISIONS.md
  3. Bangun index.html (UI baru) + import/export kompatibel
  4. Uji round-trip: import backup lama -> export -> bandingkan
  5. Deploy ke GitHub Pages (pengguna yang push)
- Resume: buka folder totekas/, baca HANDOFF.md.

## CP-02 — 2026-12-01 — v1 index.html
- Diterima dari pengguna: Code.gs + Index.html lama (Client.html/Styles.html belum).
- File dibuat: index.html; diperbarui: PROJECT_STATE, DECISIONS, TASKS, HANDOFF.
- Perintah: node --check (OK); node rt.js uji round-trip backup (semua OK).
- Status: berfungsi menurut uji logika; UI belum dites di browser.
- Langkah berikutnya: 1) pengguna upload index.html + assets/ ke repo & uji dengan backup asli; 2) minta Client.html untuk fitur yang terlewat (cetak invoice/export); 3) opsional: export CSV, PIN, seed data; 4) perbaiki sesuai temuan.

## CP-03 — 2026-12-01 — v2 UI + paritas fitur
- File diubah: index.html (±36 KB), PROJECT_STATE.md, TASKS.md, HANDOFF.md.
- Cek: node --check OK. Belum dites di browser.
- Berikutnya: 1) uji di GitHub Pages + backup asli; 2) tambah edit inline varian, export CSV/Excel, PIN lokal, seed; 3) perbaiki sesuai temuan.

## CP-04 — 2026-12-01 — v3 glassmorphism, tema, notifikasi sinkron, Excel, Google Client ID
- Objektif: UI glassmorphism seperti contoh + beberapa tema terang/gelap; notifikasi sinkron Supabase; export/print Excel rapi; input Google OAuth Client ID di Settings.
- File diubah: index.html (±70 KB), supabase_setup.sql (+realtime), SETUP.md (+fitur v3), PROJECT_STATE.md, TASKS.md, HANDOFF.md, DECISIONS.md (baru).
- Perintah: ekstrak RAR (pip unrar-cffi), node --check (OK), playwright chromium headless test + openpyxl cek xlsx (OK).
- Status app: berfungsi menurut uji lokal; sinkron Supabase/Drive nyata belum diuji.
- Berikutnya: 1) jalankan SQL realtime di Supabase; 2) uji login+sinkron 2 perangkat; 3) isi Client ID di ⚙ dan uji Drive; 4) cek tampilan mobile & tema lain; 5) edit inline varian, PIN lokal, seed.

## CP-05 — 2026-12-01 — Dashboard & filter tanggal
- File diubah: index.html (±75 KB), PROJECT_STATE.md, CHECKPOINTS.md.
- Cek: node --check OK; uji Playwright filter dashboard & invoice OK.
- Berikutnya: 1) SQL realtime + uji sinkron 2 perangkat; 2) uji Drive; 3) Excel ikut rentang tanggal dashboard; 4) cek mobile/tema.

## CP-06 — 2026-12-01 — Estimasi pendapatan Shopee -> kas masuk
- File diubah: index.html, PROJECT_STATE.md, CHECKPOINTS.md. Cek: node --check OK; uji Playwright & round-trip OK.
- Berikutnya: SQL realtime + uji sinkron; uji Drive; Excel ikut rentang Dashboard; cek mobile/tema.
