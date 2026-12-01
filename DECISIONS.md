# DECISIONS
- Tetap single-file static (GitHub Pages), tanpa framework/build — mengikuti v1–v3.
- Tema lewat CSS variables + `html[data-theme]`; disimpan di localStorage; skrip inline di <head> mencegah kilatan tema.
- Excel memakai ExcelJS (bukan SheetJS CE) karena gaya sel (warna, border, format Rp, freeze, print setup) perlu; dimuat lazy dari cdnjs 4.4.0 agar muat awal tetap ringan. Konsekuensi: butuh internet saat export pertama.
- Notifikasi sinkron: Supabase Realtime pada tabel totekas_state (filter user_id); bila ada perubahan lokal belum terkirim (`dirty`) maka tidak auto-timpa, hanya memberi peringatan; konflik tetap lewat mekanisme revisi di push().
- Google Client ID: bukan rahasia; disimpan localStorage + user_metadata Supabase (agar ikut antar perangkat); APPCFG hanya fallback. Validasi format *.apps.googleusercontent.com.
- Supabase URL & publishable key tetap di APPCFG (key publishable aman di client; jangan pernah service_role).
