-- PesanDulu: skema lengkap (satu file). Data pesanan & stok dibagi antar HP pembeli dan penjual.
-- Akses terbuka untuk anon (tanpa login) karena ini untuk demo tugas KWU.

create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  c text not null,                -- kode ambil 4 digit
  k text not null,                -- id kantin
  nama text not null,
  jam text not null,              -- 'Secepatnya' atau 'HH.MM'
  it jsonb not null,              -- [[item_id, qty], ...]
  tot integer not null,
  st smallint not null default 0, -- 0 diterima, 1 disiapkan, 2 siap, 3 selesai, 4 batal
  t bigint not null,              -- waktu pesan (ms)
  ts bigint,                      -- waktu selesai (ms)
  est integer not null,           -- estimasi otomatis (menit)
  est_pjl integer,                -- estimasi dari penjual (menit), null = otomatis
  est_at bigint                   -- waktu penjual mengatur estimasi (ms)
);
create index if not exists orders_t_idx on public.orders (t);

create table if not exists public.stok (
  id text primary key,            -- item id, mis. 'a5'
  habis boolean not null default false
);

alter table public.orders enable row level security;
alter table public.stok enable row level security;

create policy "demo baca orders" on public.orders for select to anon using (true);
create policy "demo tambah orders" on public.orders for insert to anon with check (true);
create policy "demo ubah orders" on public.orders for update to anon using (true) with check (true);
create policy "demo baca stok" on public.stok for select to anon using (true);
create policy "demo tambah stok" on public.stok for insert to anon with check (true);
create policy "demo ubah stok" on public.stok for update to anon using (true) with check (true);

alter table public.orders replica identity full;
alter table public.stok replica identity full;
alter publication supabase_realtime add table public.orders, public.stok;
