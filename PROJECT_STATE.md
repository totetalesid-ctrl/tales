# PROJECT_STATE — TOTEKAS (rebuild)
Diperbarui: 2026-12-01 (CP-06)

## Tujuan
Rebuild ToteKas (pembukuan produksi totebag) dengan UI/UX baru, static di GitHub Pages, backup JSON lama tetap valid.

## Kondisi: SEBAGIAN BERFUNGSI (v1 selesai, belum diuji di browser nyata)
- `index.html` (single file, ±23 KB, tanpa backend/framework) — ditulis dari Code.gs + Index.html lama.
- Fitur: Ringkasan, Varian & harga Shopee, Order (multi-item, status bayar otomatis, status kirim), Pembayaran vendor, Buku Kas (gabungan manual + pembayaran vendor, saldo berjalan), Pengeluaran, Backup/Restore JSON.
- Data disimpan di localStorage browser (kunci `totekas_v3`).
- Format backup identik dengan exportBackup() lama: {app:'ToteKas',version:3,exportedAt,revision,data:{variants,orders,payments,cashbookEntries,expenses}}. Import juga menerima objek state polos & order format lama (1 varian/order).

## Terverifikasi (dijalankan)
- node --check sintaks JS: OK
- Uji round-trip (node): import backup gaya lama -> export -> import ulang: identik, idempoten; order legacy termigrasi; file salah ditolak.

## Belum diverifikasi / tidak ada
- Client.html & Styles.html lama TIDAK diterima -> fitur UI lama yang hanya ada di sana (mis. cetak/ invoice, Export Sheets, filter) tidak dipetakan. Export laporan/invoice ke Google Sheets & Drive tidak ada di versi static.
- UI belum dites di browser/perangkat nyata (hanya logika data yang dites).
- Login lama (admin/123456 via Apps Script) DIHAPUS: di GitHub Pages publik, login client-side tidak aman. Data hanya ada di browser perangkat itu.
- Data contoh (SEED) tidak dimasukkan; mulai kosong atau restore backup.

## Risiko
- Data tidak sinkron antar perangkat (dulu di Google Spreadsheet). Solusi: unduh/restore backup JSON.

## CP-03 (2026-12-01) — v2 UI + paritas fitur
- Diterima: Client.html + Styles.html lama. index.html dirakit ulang: sidebar gelap + aksen emas, kartu hero saldo kas, KPI berwarna, tabel lega, responsif.
- Fitur baru vs v1: Invoice Pembayaran (pilih pembayaran, pratinjau, cetak/PDF), Simulasi Shopee (live), Detail order + riwayat bayar, toggle status kirim, filter/cari/bulan di semua tabel, rekap pengeluaran bulanan, tombol "Bayar" cepat, cetak (window.print) tiap halaman.
- Terverifikasi: node --check OK; logika data/backup tidak berubah dari CP-02 (round-trip lulus). UI belum dites di browser.
- Tidak ada (dibatasi budget sesi / tidak mungkin di static): Export ke Google Sheets/Drive (ganti: cetak PDF + backup JSON), login, edit cepat inline varian, dokumen cetak khusus tiap halaman, data contoh (seed).

## CP-04 (2026-12-01) — v3 glassmorphism + tema + notifikasi sinkron + Excel + Google Client ID
- index.html: CSS ditulis ulang (glassmorphism seperti contoh: mesh gradient, kartu kaca blur, sidebar mengambang, grafik arus kas 6 bulan). 5 tema: Malam Oranye (default), Samudra, Ungu Senja (gelap); Terang Es, Terang Hangat (terang). Kunci localStorage `totekas_theme`.
- Notifikasi sinkron Supabase: chip status di header, lonceng + riwayat (`totekas_notif`), toast berwarna, Supabase Realtime (perubahan dari perangkat lain), online/offline, konflik. Perlu `alter publication supabase_realtime add table public.totekas_state;` (sudah ditambahkan ke supabase_setup.sql — pengguna harus menjalankannya).
- Export Excel (ExcelJS 4.4.0 dari cdnjs, lazy-load): laporan lengkap 6 sheet + per halaman; header berwarna, format Rp & tanggal, total rumus SUM, zebra, autofilter, freeze, siap cetak A4.
- Pengaturan (⚙): pilih tema + input Google OAuth Client ID (validasi format, simpan ke localStorage & user_metadata Supabase) dipakai `gAuth` Drive.
- Cetak: CSS print dirapikan (latar putih, header laporan, tabel ringkas).
- Skema data/backup TIDAK diubah (blok //CORE utuh).
## Terverifikasi (CP-04)
- node --check JS: OK. Playwright (chromium headless, data contoh): render tema malam & es tanpa error JS; simpan Client ID (valid ditolak/diterima); export Excel menghasilkan 6 sheet, dibaca ulang dengan openpyxl (nilai, rumus SUM, freeze panes, autofilter benar).
## Belum diverifikasi
- Login/sinkron/Realtime Supabase nyata (tidak ada akses jaringan/kredensial di lingkungan uji). Google Drive OAuth nyata. Tampilan tema samudra/ungu & mobile hanya dirancang, tidak di-screenshot. Excel belum dibuka di aplikasi Excel/LibreOffice (hanya dibaca openpyxl).

## CP-05 (2026-12-01) — Dashboard + filter/sort tanggal, invoice per tanggal bayar
- Tab Ringkasan -> "Dashboard" (kunci tampilan tetap `ringkasan`). Filter periode (Semua/Bulan ini/Bulan lalu/3 bulan/Tahun ini/Kustom) + rentang tanggal + urutan daftar (tanggal terbaru/terlama, nominal terbesar/terkecil) + Reset. Memengaruhi KPI, saldo per tanggal akhir, grafik arus kas per bulan, daftar order belum lunas, transaksi kas, pengeluaran per kategori, pembayaran vendor.
- Invoice: filter tanggal pembayaran (dari/sampai), urutan, Reset filter; "Pilih semua tampil" menghormati rentang; invoice menampilkan rentang tanggal pembayaran terpilih.
- State filter: F.dpre/dfrom/dto/dsort (dashboard), F.ifrom/ito/isort (invoice); helper dRange/inR/srt/cashChart.
- Terverifikasi: node --check OK; Playwright (data contoh): filter Nov menyaring benar (2 kas, 1 order, 1 pembayaran), preset Bulan ini mengisi tanggal, sort nominal, invoice rentang+sort+pilih semua, tanpa error JS.
- Belum: tampilan mobile, tema selain Malam, laporan Excel belum ikut rentang dashboard (masih per bulan).

## CP-06 (2026-12-01) — Estimasi pendapatan Shopee di Order = kas masuk
- Order: field `totalShopeeProfit` kini "Estimasi pendapatan Shopee"; mode manual atau otomatis (`estAuto`, default centang untuk order baru) dari kalkulator Shopee: Σ qty × (harga jual − HPP − potongan Shopee varian), live saat item diubah, dengan rincian omzet/potongan/HPP; tombol "Pakai angka ini" di mode manual. `estDate` = tanggal kas masuk (kosong = tanggal order).
- unified() (buku kas) menambah entri masuk `src:'est'` per order (jika estimasi > 0) — ikut saldo, Dashboard (KPI "Estimasi kas masuk Shopee"), grafik, Excel (kolom Est. Pendapatan Shopee + baris ringkasan). Tidak bisa diedit dari Buku Kas (ubah dari Order). Saklar di Pengaturan: "Hitung estimasi sebagai kas masuk" (localStorage `totekas_estcash`, default aktif).
- Skema: field order baru `estAuto`,`estDate` (aditif; backup lama tetap terbaca, round-trip OK).
- Asumsi: "estimasi pendapatan" = hasil profit kalkulator Shopee (field lama). Order auto tidak otomatis ikut berubah bila harga varian diubah kemudian (dihitung ulang saat order dibuka/disimpan).
- Terverifikasi: node --check, Playwright (auto 2.052.500 untuk 100 pcs; ubah harga -> 2.500.000; manual 1.234.567; tampil di Buku Kas; saklar off menghilangkan), round-trip backup.
