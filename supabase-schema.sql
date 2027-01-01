-- Kombel SMKN 12 Surabaya — skema database (Supabase/Postgres)
-- Jalankan SEKALI di Supabase SQL Editor (tab query baru, jangan ditumpuk).
-- Semua tabel/fungsi/policy/bucket memakai awalan kombel_ / kombel- sehingga
-- aman dijalankan di project yang sama dengan website lain, tidak tercampur.
-- Prinsip: publik hanya bisa MEMBACA konten website; hanya admin
-- terautentikasi (tabel kombel_admin_users) yang bisa mengubah konten,
-- mengunggah gambar, dan menambah/menghapus admin.

create extension if not exists pgcrypto;

-- Daftar admin website
create table if not exists public.kombel_admin_users (
  email text primary key,
  created_at timestamptz not null default now()
);
-- GANTI email di bawah dengan email admin pertama, lalu buat user Auth
-- dengan email yang sama (Authentication > Users > Add user, Auto Confirm).
insert into public.kombel_admin_users(email) values ('cakbudhisant@gmail.com')
on conflict do nothing;

-- Konten website (berita/galeri/webinar/teks) dalam satu baris JSON
create table if not exists public.kombel_site_content (
  id text primary key,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
insert into public.kombel_site_content(id, data) values ('main', '{}'::jsonb)
on conflict (id) do nothing;

alter table public.kombel_admin_users enable row level security;
alter table public.kombel_site_content enable row level security;

-- Fungsi cek admin (security definer agar RLS tidak mengunci)
create or replace function public.is_kombel_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from public.kombel_admin_users a
    where lower(a.email) = lower(coalesce(auth.jwt() ->> 'email',''))
  );
$$;

-- Konten: publik boleh membaca, admin boleh mengubah
drop policy if exists kombel_content_read on public.kombel_site_content;
create policy kombel_content_read on public.kombel_site_content
  for select to anon, authenticated using (true);

drop policy if exists kombel_content_admin_write on public.kombel_site_content;
create policy kombel_content_admin_write on public.kombel_site_content
  for all to authenticated
  using (public.is_kombel_admin()) with check (public.is_kombel_admin());

-- Daftar admin: hanya admin yang bisa melihat, menambah, menghapus.
-- (Dipakai fitur "Tambah Admin" di panel; tidak ada akses publik.)
drop policy if exists kombel_admin_users_read on public.kombel_admin_users;
create policy kombel_admin_users_read on public.kombel_admin_users
  for select to authenticated using (public.is_kombel_admin());

drop policy if exists kombel_admin_users_insert on public.kombel_admin_users;
create policy kombel_admin_users_insert on public.kombel_admin_users
  for insert to authenticated with check (public.is_kombel_admin());

drop policy if exists kombel_admin_users_delete on public.kombel_admin_users;
create policy kombel_admin_users_delete on public.kombel_admin_users
  for delete to authenticated using (public.is_kombel_admin());

-- Bucket gambar publik (berita/galeri): publik membaca, admin mengunggah
insert into storage.buckets (id, name, public)
values ('kombel-images','kombel-images', true)
on conflict (id) do update set public = true;

drop policy if exists kombel_images_read on storage.objects;
create policy kombel_images_read on storage.objects
  for select to anon, authenticated using (bucket_id = 'kombel-images');

drop policy if exists kombel_images_admin_write on storage.objects;
create policy kombel_images_admin_write on storage.objects
  for all to authenticated
  using (bucket_id = 'kombel-images' and public.is_kombel_admin())
  with check (bucket_id = 'kombel-images' and public.is_kombel_admin());

-- Catatan pengaturan Auth (di dashboard, bukan SQL):
-- 1. Authentication > Providers > Email: "Allow new users to sign up" ON
--    dan "Confirm email" OFF, agar fitur Tambah Admin bisa membuat akun
--    yang langsung bisa login. Akun baru TIDAK otomatis jadi admin —
--    hanya email di kombel_admin_users yang bisa masuk panel.
-- 2. Authentication > URL Configuration: Site URL = alamat website Kombel,
--    Redirect URLs tambahkan alamat website + "/**" agar link reset
--    password membuka form "Buat Password Baru" di website.
