# PesanDulu

Aplikasi pemesanan kantin untuk demo KWU. Satu file `index.html`, tanpa build.

- **Pembeli** memilih kantin dan menu, lalu mendapat nota dengan kode ambil 4 digit. Status dan estimasi waktunya berubah langsung (realtime).
- **Penjual** (per kantin) melihat antrean, mengatur estimasi (− / +), memajukan status, membatalkan pesanan, dan menandai menu habis.

Data disimpan di Supabase (tabel `orders` dan `stok`, realtime). Skemanya ada di `supabase/migrations/20261202000000_init.sql`. Aplikasi di-deploy ke Vercel.

Link demo: `/#pembeli`, `/#penjual-A`, `/#penjual-B`.
