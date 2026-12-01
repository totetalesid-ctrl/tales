# Setup ToteKas (Supabase + Google Drive)
## Supabase
1. Buat project di supabase.com. Jalankan `supabase_setup.sql` di SQL Editor.
2. Authentication → Providers → Email: **matikan "Allow new users to sign up"**.
3. Authentication → Users → Add user: isi email + password (ini ID & password login aplikasi).
4. Project Settings → API: salin **Project URL** dan **anon public key** ke blok `APPCFG` di index.html.
   JANGAN pernah memakai `service_role` key di index.html.
## Google Drive
1. console.cloud.google.com → project baru → APIs & Services → Library → aktifkan **Google Drive API**.
2. OAuth consent screen (External) → tambahkan email Anda sebagai Test user.
3. Credentials → Create OAuth client ID → Web application → Authorized JavaScript origins: `https://totetalesid-ctrl.github.io`.
4. Salin Client ID ke `APPCFG.GOOGLE_CLIENT_ID`. Scope yang dipakai: drive.file (hanya file buatan aplikasi).
## Deploy
Upload index.html + folder assets/ ke repo GitHub Pages.
## Fitur v3
- **Tema**: ikon bulan (atas kanan) = ganti tema cepat; ⚙ Pengaturan = pilih 5 tema (3 gelap, 2 terang). Tersimpan di browser.
- **Notifikasi sinkron**: chip status ☁ di header + ikon 🔔 (riwayat 40 notifikasi). Notifikasi lintas perangkat butuh baris `alter publication supabase_realtime ...` di `supabase_setup.sql` (jalankan sekali). Tanpa itu sinkron tetap jalan, hanya tanpa notifikasi realtime.
- **Excel**: "Laporan Excel" (sidebar) = 1 file, 6 sheet, filter periode bulan; tombol "⬇ Excel" di tiap halaman = sheet halaman itu. Library ExcelJS dimuat dari cdnjs saat pertama dipakai (butuh internet).
- **Google OAuth Client ID**: ⚙ Pengaturan → isi → Simpan. Disimpan di browser dan di metadata akun Supabase (ikut ke perangkat lain). Nilai di `APPCFG.GOOGLE_CLIENT_ID` hanya fallback.
