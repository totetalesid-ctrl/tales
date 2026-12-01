-- Jalankan di Supabase: SQL Editor -> New query -> Run
create table if not exists public.totekas_state (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  data       jsonb   not null default '{}'::jsonb,
  revision   integer not null default 1,
  updated_at timestamptz not null default now()
);
alter table public.totekas_state enable row level security;
create policy "owner select" on public.totekas_state for select using (auth.uid() = user_id);
create policy "owner insert" on public.totekas_state for insert with check (auth.uid() = user_id);
create policy "owner update" on public.totekas_state for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
-- Tidak ada policy delete: data tidak bisa dihapus dari aplikasi.

-- Notifikasi sinkron realtime antar perangkat (v3). Jalankan sekali:
alter publication supabase_realtime add table public.totekas_state;
-- Jika muncul error "already member of publication", abaikan (sudah aktif).
