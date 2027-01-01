// Konfigurasi backend Kombel SMKN 12 Surabaya.
// Isi URL + publishable/anon key project database agar admin online aktif
// (login email+password, berita/galeri/webinar/teks terbit untuk semua pengunjung,
// tambah admin). Tabel/bucket Kombel memakai awalan kombel_ / kombel- sehingga
// aman berbagi project dengan website lain tanpa tercampur.
// Kosong = mode lokal PIN (perubahan hanya tersimpan di browser admin).
// Hanya publishable/anon key yang boleh di sini. JANGAN taruh service_role/secret key.
window.KOMBEL_CONFIG = {
  supabaseUrl: "",        // contoh: "https://xxxx.supabase.co"
  supabaseAnonKey: ""     // publishable/anon key proyek
};
