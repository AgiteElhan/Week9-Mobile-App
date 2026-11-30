# Tugas pertemuan 9 – Implementasi Firebase Cloud Messaging (FCM)

## Deskripsi Tugs

Tugas ini merupakan tugas praktikum Flutter yang membahas implementasi Firebase Cloud Messaging (FCM) untuk mengirim dan menerima notifikasi.

Pada tugas ini, notifikasi dikirim melalui backend menggunakan PHP, kemudian Firebase Cloud Messaging meneruskan notifikasi tersebut ke aplikasi Flutter yang berjalan di Android Emulator.

Tujuan dari tugas ini adalah memahami bagaimana cara menghubungkan backend PHP dengan aplikasi Flutter menggunakan Firebase Cloud Messaging.

## Teknologi yang Digunakan

- **Flutter** 
- **Dart** 
- **Firebase Core** 
- **Firebase Cloud Messaging (FCM)** 
- **Flutter Local Notifications** 
- **PHP** 


## Fitur yang Dibuat

1. **Login dan Home Page**  
   Pengguna dapat masuk ke aplikasi dan melihat halaman utama.

2. **Menampilkan FCM Token**  
   Aplikasi mengambil token FCM dari Firebase yang digunakan sebagai identitas tujuan pengiriman notifikasi.

3. **Mengirim Notifikasi dari Backend PHP**  
   Backend PHP digunakan untuk mengirim notifikasi ke Firebase Cloud Messaging menggunakan HTTP v1 API.

4. **Menerima Notifikasi**  
   Aplikasi Flutter dapat menerima notifikasi dalam kondisi foreground maupun background.

5. **Menampilkan Detail Notifikasi**  
   Ketika notifikasi dibuka, aplikasi menampilkan halaman detail yang berisi judul, isi pesan, dan data tambahan yang dikirim dari backend.

6. **Menyalin FCM Token**  
   Pengguna dapat menyalin token FCM melalui tombol yang tersedia di halaman aplikasi.

## Alur Kerja Aplikasi

1. Aplikasi Flutter dijalankan dan terhubung dengan Firebase.
2. Firebase menghasilkan FCM Token untuk perangkat.
3. Token tersebut digunakan sebagai tujuan pengiriman notifikasi dari backend PHP.
4. Backend PHP mengirimkan payload notifikasi ke Firebase Cloud Messaging.
5. Firebase meneruskan notifikasi ke perangkat yang dituju.
6. Aplikasi Flutter menerima dan menampilkan notifikasi.
7. Pengguna dapat membuka notifikasi untuk melihat detail pesan.

## Contoh Notifikasi

Berikut merupakan tampilan notifikasi yang berhasil dikirim melalui backend PHP dan diterima oleh aplikasi Flutter.

### Halaman Detail Notifikasi

![Halaman Detail Notifikasi](assets/notif_detail.png)

## Cara Menjalankan Project

### 1. Menjalankan Aplikasi Flutter

Pastikan Flutter dan Android Emulator sudah tersedia.

Buka terminal pada folder project Flutter, kemudian jalankan:

```bash
flutter pub get
flutter run
```

### 2. Menjalankan Backend PHP

Masuk ke folder backend PHP melalui terminal:

```bash
cd backend
```

Kemudian jalankan server PHP:

```bash
php -S 0.0.0.0:8000
```

Backend dapat diakses melalui browser menggunakan:

```text
http://localhost:8000
```

### 3. Mengirim Notifikasi

1. Jalankan aplikasi Flutter pada emulator.
2. Salin FCM Token yang muncul pada aplikasi.
3. Pastikan backend PHP sudah berjalan.
4. Kirim notifikasi melalui halaman backend PHP.
5. Periksa emulator untuk memastikan notifikasi berhasil diterima.

## Catatan

- Backend PHP dan aplikasi Flutter berada dalam satu repository, tetapi disimpan dalam folder yang berbeda.
- File kredensial Firebase Service Account tidak disertakan dalam repository karena bersifat rahasia.
- Untuk mengakses backend dari Android Emulator, gunakan alamat `10.0.2.2` sebagai pengganti `localhost` jika aplikasi perlu melakukan request ke server lokal.
