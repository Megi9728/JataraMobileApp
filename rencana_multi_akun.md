# Dukungan Multi-Akun & Pemisahan Daftar Pesanan

Saat ini, aplikasi hanya menyimpan satu data akun di dalam memori (`SharedPreferences`). Jika pengguna mendaftar ulang, data akun lama akan tertimpa. Selain itu, daftar pesanan juga bersifat global sehingga semua akun melihat riwayat pesanan yang sama.

Perubahan ini bertujuan untuk mengubah sistem penyimpanan agar mendukung pendaftaran dan login untuk banyak akun, sekaligus memisahkan daftar pesanan berdasarkan akun yang sedang *login*.

## User Review Required

> [!IMPORTANT]
> Karena kita mengubah struktur penyimpanan data, akun yang **sebelumnya** sudah didaftarkan dengan cara lama (struktur lama) mungkin tidak bisa terbaca lagi. Pengguna harus membuat akun baru lagi saat aplikasi berjalan dengan struktur data baru ini. Apakah ini bisa diterima?

## Proposed Changes

Kita akan mengubah cara `SharedPreferences` menyimpan data. Alih-alih menyimpan `reg_email` atau `reg_name` secara individu, kita akan menyimpan daftar (list) JSON bernama `users_list`.

### Halaman Pendaftaran (page_daftar.dart)
Akan diubah agar menyimpan data pendaftar baru ke dalam daftar `users_list` alih-alih menimpa data lama. Selain itu, kita tidak akan lagi mereset daftar pesanan secara paksa di sini.

### Halaman Login (page_login.dart)
Akan diubah agar mencari kecocokan *Username/Email* dan *Password* dari `users_list` yang telah kita simpan.

### Halaman Form Sewa (form_sewa.dart)
Saat melakukan pemesanan, aplikasi harus tahu siapa yang sedang memesan. Kita akan menyimpan pesanan ke `daftarPesanan_<email_pengguna>` agar setiap pengguna memiliki daftar pesanan sendiri-sendiri.

### Halaman Daftar Pesanan (page_pesanan.dart)
Akan diubah agar hanya memuat daftar pesanan milik pengguna yang sedang aktif (login).

## Verification Plan
1. Jalankan aplikasi, daftar 2 akun berbeda (misal `Akun A` dan `Akun B`).
2. Login sebagai `Akun A`, buat pesanan sewa kendaraan.
3. Logout (lewat halaman profil), lalu login sebagai `Akun B`.
4. Buka daftar pesanan, pastikan pesanan `Akun A` tidak terlihat oleh `Akun B`.
5. Login kembali sebagai `Akun A` dan pastikan pesanannya masih ada.
