# Penjelasan Aplikasi Jatara Rental (Detail Baris per Baris)

File ini berisi penjelasan sangat rinci mengenai komponen utama dan alur kode yang digunakan dalam aplikasi Flutter ini, ditujukan untuk mempermudah penjelasan ketika ditanya baris per baris oleh dosen.

## 1. Teknologi dan Package yang Digunakan
- **Flutter & Dart**: Framework utama untuk membangun UI (User Interface) aplikasi.
- **`shared_preferences`**: Package tambahan untuk menyimpan data secara lokal (di memori HP). Data disimpan berpasangan (*key-value*) dan tidak hilang meskipun aplikasi ditutup (persisten).

---

## 2. Alur Pendaftaran (`page_daftar.dart`)
Halaman ini adalah tempat pengguna baru membuat akun.

### A. Controller Input
Digunakan untuk menangkap teks yang diketik oleh pengguna di kolom isian.
```dart
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
```
**Penjelasan:**
- `TextEditingController()`: Adalah sebuah class bawaan Flutter yang fungsinya "memegang" dan membaca apapun yang diketikkan user di widget `TextField`.
- `final`: Keyword yang menandakan bahwa variabel `...Controller` ini nilainya konstan dan referensinya tidak akan diganti dengan objek controller yang baru.

### B. Fungsi `prosesDaftar()`
Fungsi ini dipanggil saat tombol "DAFTAR" ditekan.
```dart
  Future<void> prosesDaftar(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('reg_name', nameController.text);
    await prefs.setString('reg_email', emailController.text);
    await prefs.setString('reg_phone', phoneController.text);
    await prefs.setString('reg_password', passwordController.text);
    
    // Hapus riwayat pesanan lama karena ini adalah akun baru
    await prefs.remove('daftarPesanan');
  }
```
**Penjelasan Baris per Baris:**
- `Future<void> prosesDaftar(...) async`: Mendeklarasikan sebuah fungsi *asynchronous* (berjalan di background/tidak memblokir UI) bernama `prosesDaftar`. `void` berarti fungsi ini tidak membalikkan nilai kembalian apapun setelah selesai.
- `final prefs = await SharedPreferences.getInstance();`: Memanggil instance dari `SharedPreferences` untuk membuka akses membaca dan menulis ke memori lokal HP. Kata `await` wajib dipakai karena proses membaca memori fisik butuh waktu.
- `await prefs.setString('reg_name', nameController.text);`: Menyimpan nilai teks yang diketik di kolom nama (`nameController.text`) ke memori HP dengan kunci / nama pengenal `'reg_name'`.
- Tiga baris berikutnya melakukan hal yang sama untuk email, nomor telepon, dan password, dengan kunci mereka masing-masing.
- `await prefs.remove('daftarPesanan');`: Menghapus data dengan kunci `'daftarPesanan'` (jika ada) di HP. Ini memastikan bahwa akun baru ini tidak mewarisi riwayat pesanan dari akun sebelumnya yang pernah login di perangkat (HP) yang sama.

### C. Menampilkan Notifikasi (SnackBar)
```dart
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('Pendaftaran Berhasil! Silakan Login.')),
  );
  Navigator.pop(context);
```
**Penjelasan:**
- `ScaffoldMessenger.of(context).showSnackBar(...)`: Menampilkan pop-up kecil berwarna di bagian bawah layar (SnackBar) yang biasa digunakan untuk notifikasi sukses/gagal secara responsif.
- `Navigator.pop(context);`: Perintah navigasi untuk "menutup" atau membuang halaman pendaftaran (PageDaftar) saat ini dari tumpukan layar (stack), sehingga otomatis aplikasi akan kembali ke halaman di bawahnya (yaitu halaman Login).

---

## 3. Alur Login (`page_login.dart`)

### A. Tombol Menuju Pendaftaran
```dart
  GestureDetector(
    onTap: () {
      Navigator.pushNamed(context, '/register');
    },
    child: const Text('Daftar Sekarang', style: TextStyle(color: Colors.blue)),
  ),
```
**Penjelasan:**
- `GestureDetector`: Widget transparan bawaan Flutter yang membungkus elemen UI agar bisa mendeteksi sentuhan (klik, geser, tahan lama, dll) dari pengguna.
- `onTap: () { ... }`: Event trigger yang akan dijalankan ketika pengguna "tap" atau mengklik child di dalamnya.
- `Navigator.pushNamed(...)`: Berpindah halaman ke *route* (rute) bernama `'/register'`, yang sudah didaftarkan di dalam fungsi utama (`main.dart`) agar mengarah ke halaman `PageDaftar`.

### B. Fungsi `prosesLogin()`
```dart
  Future<void> prosesLogin() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Mengambil data pendaftaran
    String savedName = prefs.getString('reg_name') ?? '';
    String savedEmail = prefs.getString('reg_email') ?? '';
    String savedPassword = prefs.getString('reg_password') ?? '';
    
    // Mengambil input dari user
    String inputUser = usernameEmailController.text;
    String inputPass = passwordController.text;

    // Logika Pengecekan
    if ((inputUser == savedName || inputUser == savedEmail) && inputPass == savedPassword) {
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('userName', savedName);
      await prefs.setString('userEmail', savedEmail);
      
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/main');
      }
    } else {
      // (kode untuk menampilkan pesan error salah password/username)
    }
  }
```
**Penjelasan Baris per Baris:**
- `final prefs = await SharedPreferences.getInstance();`: Buka akses memori lokal HP.
- `String savedName = prefs.getString('reg_name') ?? '';`: Mencoba mengambil nilai string dari memori menggunakan kunci `'reg_name'`. Tanda `?? ''` (Null Coalescing Operator) bertugas mengantisipasi jika datanya belum ada, maka gantikan dengan string kosong `''` agar aplikasi tidak error (*NullPointerException*).
- `String inputUser = usernameEmailController.text;`: Mengambil apa yang sedang diketikkan user di kolom username/email pada saat tombol masuk ditekan.
- `if ((inputUser == savedName || inputUser == savedEmail) ...)`: Pengecekan logika percabangan IF. Artinya: Jika input user SAMA DENGAN nama yang terdaftar ATAU (`||`) SAMA DENGAN email yang terdaftar...
- `&& inputPass == savedPassword`: DAN (`&&` wajib) password yang diinput SAMA DENGAN password yang terdaftar...
- Jika kondisi logika di atas bernilai `true` (berarti Login sukses):
  - `await prefs.setBool('isLoggedIn', true);`: Buat kunci baru bernama `isLoggedIn` dengan tipe data boolean bernilai `true`. Ini adalah sebuah **Penanda Status Sesi** bahwa user sudah berhasil masuk ke aplikasi.
  - `await prefs.setString('userName', savedName);`: Simpan nama pendaftar tadi ke kunci sesi (session variables) bernama `userName` yang nantinya akan dipakai di halaman Beranda & Profil.
  - `if (mounted) { ... }`: Memastikan halaman login masih ada/tampil di layar sebelum melakukan *push* perpindahan halaman. Ini adalah standar keamanan (*best practice*) di Flutter untuk mencegah error *memory leak*.
  - `Navigator.pushReplacementNamed(...)`: Pindah ke halaman `'/main'` (Beranda), dan HANCURKAN halaman login dari memori (`pushReplacement`) agar saat user menekan tombol 'Back' fisik di HP, ia tidak terlempar kembali ke halaman login.

---

## 4. Struktur Navigasi Utama (`main.dart`)

### A. Pengecekan Status Login Awal (FutureBuilder)
```dart
  home: FutureBuilder<bool>(
    future: checkLoginStatus(),
    builder: (context, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }
      if (snapshot.data == true) {
        return const MainNavigation(); 
      }
      return const PageLogin(); 
    },
  ),
```
**Penjelasan Baris per Baris:**
- `home: FutureBuilder<bool>`: Mendefinisikan beranda utama aplikasi berupa widget yang mendengarkan hasil dari proses asinkron yang mengembalikan nilai boolean (`bool`).
- `future: checkLoginStatus()`: Menjalankan fungsi buatan sendiri yang tugasnya membaca boolean `isLoggedIn` dari memori.
- `builder: (context, snapshot)`: Membangun elemen UI berdasarkan status terkini pemrosesan (`snapshot`).
- `if (snapshot.connectionState == ConnectionState.waiting)`: Selama aplikasi sedang loading / menunggu sistem membaca memori...
- `return const Scaffold(body: Center(child: CircularProgressIndicator()));`: Tampilkan antarmuka yang berisi lingkaran biru berputar (Loading spinner) di tengah layar.
- `if (snapshot.data == true)`: Jika data dari memori sudah terbaca dan hasilnya `true` (artinya pernah login dan belum logout)...
- `return const MainNavigation();`: Tampilkan menu *bottom tab* yang berisi beranda utama aplikasi.
- `return const PageLogin();`: Jika hasilnya bukan `true` (misal belum daftar / sudah logout), paksa user kembali ke halaman Login.

### B. AppBar Dinamis (Inisial Nama)
```dart
  Future<void> _loadUserInitial() async {
    final prefs = await SharedPreferences.getInstance();
    String? name = prefs.getString('userName');
    if (name != null && name.isNotEmpty) {
      setState(() {
        userInitial = name.substring(0, 1).toUpperCase();
      });
    }
  }
```
**Penjelasan Baris per Baris:**
- `String? name = prefs.getString('userName');`: Ambil data sesi nama pengguna. Tanda `?` (Nullable String) menunjukkan bahwa di awal nilainya bisa saja `null` jika tidak ditemukan.
- `if (name != null && name.isNotEmpty)`: Validasi keamanan: Pastikan namanya benar-benar ADA di memori dan TIDAK kosong string-nya, baru jalankan kode di bawahnya.
- `setState(() { ... })`: Memberitahu kerangka kerja (framework) Flutter bahwa ada perubahan variabel (*state*), dan perintahkan layar untuk melukis ulang (re-render) tampilan UI dengan huruf inisial terbaru.
- `name.substring(0, 1)`: Fungsi manipulasi *string*: Potong teks nama aslinya, ambil mulai dari karakter ke-0 (huruf pertama) hingga sebelum karakter ke-1. Artinya mengambil murni 1 huruf saja.
- `.toUpperCase()`: Fungsi memformat huruf tunggal tersebut menjadi huruf Kapital (Besar).

---

## 5. Pengelolaan Data Kendaraan (`data_kendaraan.dart`)
```dart
const List<Map<String, dynamic>> daftarKendaraan = [
  {
    'name': 'Honda Beat',
    'type': 'Motor',
    'price': '80.000',
    'seats': '2',
    'image': 'https://linkgambar.com/beat.jpg',
  },
  // ... (Data lainnya)
];
```
**Penjelasan Baris per Baris:**
- `const List`: Mendeklarasikan sebuah array (kumpulan data) yang nilainya dikunci dan bersifat permanen (`const`) selama aplikasi berjalan.
- `<Map<String, dynamic>>`: Menjelaskan tipe generik list-nya. Setiap kotak dalam List adalah sebuah `Map` (struktur data berbasis *Key-Value* yang mirip JSON).
- `String` untuk kuncinya (harus teks, misal `'name'`), dan `dynamic` untuk isinya (bebas bisa berupa angka int, teks string, maupun boolean).
- Hal ini merupakan konsep "Mock Database" atau Data Tersentralisasi, sehingga kita hanya perlu menulisnya 1 kali dan bisa di-*import* di banyak halaman secara konsisten.

---

## 6. Halaman Beranda (`page_beranda.dart`)
Fitur Pencarian menggunakan perulangan array:
```dart
  var filteredList = daftarKendaraan.where((mobil) {
    return mobil['name'].toString().toLowerCase().contains(
      searchQuery.toLowerCase(),
    );
  }).toList();
```
**Penjelasan Baris per Baris:**
- `var filteredList`: Membuat variabel keranjang lokal untuk menampung data mobil yang sudah lolos penyaringan pencarian.
- `daftarKendaraan.where((mobil) { ... })`: Memanggil method bawaan List yaitu `.where` yang berfungsi untuk *looping* (perulangan) mengecek setiap objek di dalam array `daftarKendaraan`. Variabel sementara `mobil` digunakan sebagai nama pengganti elemen tersebut pada iterasi saat ini.
- `mobil['name'].toString().toLowerCase()`: Ambil nilai di dalam kolom `'name'` dari map tersebut, pastikan jadi teks murni (`toString()`), lalu ubah hurufnya jadi kecil semua (`toLowerCase()`). Hal ini dilakukan agar sistem pencarian tidak peduli tentang format Huruf Besar / Huruf Kecil (*Case Insensitive*).
- `.contains( searchQuery.toLowerCase() )`: Perintah inti logika penyaringan: Lakukan pengecekan apakah nama mobil yang huruf kecil tadi, MENGANDUNG (`contains`) kombinasi huruf yang sedang diketik user di kolom pencarian (`searchQuery`) yang juga diubah jadi huruf kecil.
- `.toList()`: Karena metode `.where` menghasilkan bentuk tipe data `Iterable`, maka wajib dikonversi kembali menjadi sebuah Array/List normal agar Flutter bisa merendernya (menampilkannya) ke layar menggunakan fungsi for-loop UI.

---

## 7. Alur Logout (`page_profil.dart`)
```dart
  Future<void> prosesLogout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    
    await prefs.remove('isLoggedIn');
    await prefs.remove('userName');
    await prefs.remove('userEmail');
    await prefs.remove('userPhone');

    if (context.mounted) {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }
```
**Penjelasan Baris per Baris:**
- `await prefs.remove('isLoggedIn');`: Menghapus secara spesifik kunci penanda sesi (`isLoggedIn`) dari memori fisik HP. Jika ini hilang, maka status user menjadi "Belum Login".
- `await prefs.remove('userName');`: Menghapus data sesi lainnya seperti nama, email, dan telepon yang aktif dari perangkat.
- **Konsep Penting:** Perintah `.clear()` (yang menghapus seluruh penyimpanan HP untuk aplikasi ini) sengaja **TIDAK DIGUNAKAN**. Mengapa? Karena jika memori di-clear seluruhnya, maka data `'reg_name'` & `'reg_password'` (data pendaftaran) juga ikut musnah, yang membuat akun pengguna jadi hangus dan dia tidak akan bisa login lagi dengan akun yang sama. Dengan memakai `.remove()` untuk nilai spesifik yang diinginkan saja, data *database* pendaftaran tetap utuh dan aman.
- `Navigator.pushReplacementNamed(context, '/login');`: Setelah sesi dihapus dan dibersihkan dari memori, tendang (kembalikan) user ke halaman awal Login dan blokir kemampuannya untuk kembali ke profil dengan menghapus profil dari riwayat jendela navigasi.
