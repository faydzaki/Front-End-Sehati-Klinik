🏥 Klinik Sehati – Mobile Application

Aplikasi mobile berbasis Flutter (Dart) dengan backend Laravel yang dirancang untuk mempermudah layanan kesehatan digital di Klinik Sehati.
Fitur utama mencakup pemesanan ambulans, pembuatan janji temu, dan booking kamar rawat inap secara online.

📱 Tech Stack
Mobile App

Flutter 3.x (Dart)

State Management (Provider / GetX / Riverpod – sesuaikan)

REST API integration (Dio / http)

Firebase (optional: push notification)

Backend

Laravel 10.x

MySQL / MariaDB

Laravel Sanctum (API Authentication)

Laravel Resource & Validation

Admin Dashboard (untuk verifikasi & pengelolaan data)

📌 Fitur Utama Aplikasi
1. Pemesanan Ambulans

User mengisi Form Ambulance

Data dikirim ke admin untuk dicek & dikonfirmasi

User melihat status: "Sabar rek, confirm dulu sama admin”

Jika disetujui → ambulance siap berangkat (ambulance otw)

2. Pembuatan Janji Temu

User mengisi Form Janji Temu

User melakukan pembayaran

Admin memverifikasi pembayaran & ketersediaan dokter

User mendapatkan kartu selamat + info temu

3. Booking Kamar Rawat Inap

User mengisi Form Booking Kamar

Admin mengecek kamar kosong

Setelah disetujui, user mendapatkan kartu selamat + info kamar tersedia

🧩 Business Process (Flowchart Singkat)

Berikut penjelasan dari diagram alur:

1. User Memilih Layanan

Ambulance

Janji Temu

Booking Kamar

↓

2. User Mengisi Form Terkait Layanan

Form Ambulance

Form Janji

Form Booking Kamar

↓

3. Sistem Mengirimkan Data ke Admin

Ambulance → admin melakukan konfirmasi

Janji Temu → admin cek & verifikasi pembayaran

Booking Kamar → admin cek ketersediaan kamar

↓

4. Admin Memproses Data

Admin melalui PC Admin / Web Admin:

konfirmasi permintaan ambulance

memvalidasi pembayaran janji temu

mengecek kamar kosong

↓

5. User Menerima Notifikasi / Hasil

Ambulance → “Ambulance OTW”

Janji Temu → Kartu Selamat + Informasi Jadwal

Booking Kamar → Kartu Selamat + Informasi Kamar Tersedia

🛠️ Cara Menjalankan Aplikasi (Development)
Mobile (Flutter)
# Clone repository
git clone https://github.com/username/klinik-sehati-mobile.git
cd klinik-sehati-mobile

# Install dependencies
flutter pub get

# Run app
flutter run

Backend (Laravel)
# Clone repository
git clone https://github.com/username/klinik-sehati-backend.git
cd klinik-sehati-backend

# Install dependencies
composer install

# Copy environment file
cp .env.example .env

# Generate key
php artisan key:generate

# Set database in .env then run migration
php artisan migrate

# Run server
php artisan serve

🔗 API Integration

Aplikasi Flutter terhubung ke backend melalui endpoint seperti:

Fitur	Endpoint
Booking Ambulance	POST /api/ambulance
Janji Temu	POST /api/janji
Booking Kamar	POST /api/booking-kamar
Status Layanan	GET /api/status/{id}
Login/Register	POST /api/auth/login
👤 Aktor Sistem
User Mobile

Mengisi form layanan

Melihat status layanan

Mendapat kartu & informasi hasil konfirmasi

Admin (Web Admin)

Melihat semua request dari mobile

Melakukan verifikasi / konfirmasi

Mengatur ketersediaan kamar dan jadwal dokter

Mengupdate status layanan

🎯 Tujuan Pengembangan

Mempermudah pasien mengakses layanan klinik secara cepat melalui mobile

Mempercepat proses administrasi dengan dashboard admin terpusat

Mengurangi antrean & mengefisiensi operasional klinik

Mewujudkan pelayanan kesehatan yang modern dan terintegrasi
