# TaskFlow Full Workspace

Aplikasi React + Vite + Supabase untuk workspace kelompok.

## Menjalankan aplikasi
1. Install Node.js versi LTS.
2. Buka folder proyek di Terminal.
3. Jalankan `npm install`.
4. Pastikan `.env` berisi `VITE_SUPABASE_URL` dan `VITE_SUPABASE_ANON_KEY` (publishable key).
5. Jalankan `npm run dev`.
6. Untuk production, jalankan `npm run build` lalu deploy folder `dist`.

## Chat kelompok
- Pesan disimpan di tabel `public.chat_messages`.
- Anggota yang login dapat membaca chat dan mengirim pesan; edit/hapus hanya untuk pemilik pesan.
- Chat menggunakan Supabase Realtime; indikator di header chat menunjukkan status koneksi.
- Kolom pesan mendukung beberapa baris: Enter untuk mengirim dan Shift+Enter untuk baris baru.
- Jika perlu menyiapkan database dari awal, jalankan `supabase-chat-migration.sql` di Supabase SQL Editor.

## Catatan
Jangan pernah memasukkan Supabase service-role key ke frontend. Gunakan publishable/anon key dan RLS.
