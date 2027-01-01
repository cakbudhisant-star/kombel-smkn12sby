# Website Kombel SMKN 12 Surabaya

Website Komunitas Belajar (Kombel) SMK Negeri 12 Surabaya — Kurikulum Merdeka,
Merdeka Belajar, Merdeka Mengajar, dan program KSRG (Kandidat Sekolah Rujukan
Google). Tema biru–kuning bersih, berbeda dari website sekolah lain.

Konten diambil dari survei https://www.kombel-smkn12sby.my.id/halaman-muka
(1 Januari 2027). Data yang belum diketahui ditulis sebagai placeholder
`[dalam kurung siku]` — jangan dianggap data resmi sebelum diganti sekolah.

## Isi website

- **Beranda** — slider 3 slide, jam live WIB, running text pelan,
  tiga pilar Kurikulum Merdeka / Merdeka Belajar / Merdeka Mengajar.
- **Profil** — tentang Kombel, kolaborasi antarjurusan, praktik baik,
  pembelajaran digital.
- **KSRG** — Kandidat Sekolah Rujukan Google: bootcamp 13–15 Agustus 2024,
  sertifikat 23 Desember 2024, Workshop KSRG, Kelas Digital, Kelas Digital
  Chromebook, Karya Siswa, Dashboard Alumni, dan Karya Guru 9 jurusan
  (Desain Interior, Produksi Film, DKV, Kriya Kulit, Seni Musik, Animasi,
  Informatika, Umum, Seni Lukis).
- **Webinar** — 3 kartu webinar (judul masih placeholder, edit di admin).
- **Berita** — kabar Kombel (bawaan: bootcamp & sertifikat KSRG).
- **Galeri** — foto kegiatan (mulai kosong, isi lewat admin).
- **Kontak** — grup WhatsApp Kombel:
  https://chat.whatsapp.com/B6T5h6wit8n5HrwubgV7jt
- **Chatbot "Tanya Kombel"** — jawab otomatis soal Kombel, KSRG, jurusan,
  webinar, Chromebook, alumni, dan grup WhatsApp.

## Admin

Tombol **🔐 Admin Website** ada di footer paling bawah.

### Mode online (disarankan)

1. Buat/pakai project Supabase, jalankan `supabase-schema.sql` SEKALI di
   SQL Editor (tab query baru, jangan ditumpuk). Ganti email admin pertama
   di dalam SQL bila perlu.
2. Buat user Auth dengan email admin yang sama
   (Authentication > Users > Add user, centang Auto Confirm).
3. Authentication > Providers > Email: **Allow new users to sign up ON**,
   **Confirm email OFF** (agar fitur Tambah Admin langsung bisa login).
4. Authentication > URL Configuration: Site URL = alamat website Kombel,
   Redirect URLs tambahkan alamat website + `/**` (untuk link reset password).
5. Isi `config.js` dengan URL project + publishable/anon key.
   **Jangan** taruh service_role/secret key di config.
6. Login admin: email + password. Tab: Berita (auto-draf, tulisan tidak
   hilang), Galeri, Webinar, Teks, **Admin** (tambah/hapus admin),
   Data (cadangan JSON, reset, **Keluar Admin**). Tombol Keluar Admin juga
   ada di kanan atas panel. Lupa password: tombol kirim link reset di
   halaman login → membuka form **Buat Password Baru**.
7. Gambar berita/galeri diunggah terkompres maks 1200px ke bucket
   `kombel-images`. Tabel memakai awalan `kombel_`, aman berbagi project
   dengan website lain.

### Mode lokal (config kosong)

Login memakai **PIN 121212**. Perubahan hanya tersimpan di browser admin
(localStorage) dan tidak tampil untuk pengunjung lain. Fitur tambah admin
tidak tersedia di mode lokal.

## Placeholder yang perlu diganti sekolah

- `[Judul webinar 1/2/3]`, `[Tanggal webinar]`, deskripsi webinar.
- `[Jadwal dan materi workshop menyusul]` (Workshop KSRG).
- `[Karya siswa akan ditampilkan di sini]`.
- `[Tautan dashboard alumni menyusul]`.
- `[Alamat sekolah]`, `[email kombel/sekolah]` di Kontak.
- Galeri masih kosong — unggah foto kegiatan lewat admin.
- Logo masih monogram "K" — ganti dengan logo resmi Kombel/sekolah bila ada.

## Deploy

Statis murni (index.html + config.js), siap GitHub + Vercel seperti website
sekolah lainnya. `vercel.json` sudah disertakan. ZIP:
`kombel-smkn12sby-website.zip`.
