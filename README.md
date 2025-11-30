🏥 KLINIK SEHATI – Mobile Health Service Application

Final Project – Mobile Development & Backend Integration
👨‍💻 Frontend: Flutter (Dart)
🖥️ Backend: Laravel
📚 Studi Kasus: Digitalisasi Layanan Klinik Sehati

🔍 Deskripsi Proyek

Klinik Sehati adalah aplikasi layanan kesehatan berbasis Flutter dengan backend Laravel, yang dirancang untuk mempermudah pasien dalam mengakses layanan klinik secara digital. Aplikasi ini menyediakan tiga layanan utama: Pemesanan Ambulans, Pembuatan Janji Temu, dan Booking Kamar Rawat Inap.

Seluruh proses terintegrasi melalui sistem admin berbasis web, sehingga setiap permintaan pasien dapat diproses, diverifikasi, dan dikonfirmasi secara real-time oleh pihak klinik.

💻 Teknologi yang Digunakan
| Teknologi            | Deskripsi                             |
| -------------------- | ------------------------------------- |
| **Frontend**         | Flutter (Dart)                        |
| **Backend**          | Laravel 10.x                          |
| **Database**         | MySQL / MariaDB                       |
| **API Auth**         | Laravel Sanctum                       |
| **State Management** | Provider / GetX / Riverpod (opsional) |
| **Tools**            | VS Code, Postman, Git & GitHub        |

🚀 Fitur Aplikasi
🚑 1. Pemesanan Ambulans
- User mengisi Form Ambulance
- Permintaan dikirim ke admin untuk dicek dan dikonfirmasi
- Status awal: “Sabar rek, confirm dulu sama admin”
- Jika disetujui → ambulance OTW ke lokasi user

📅 2. Pembuatan Janji Temu
- User mengisi Form Janji Temu
- Melakukan pembayaran sesuai prosedur
- Admin memverifikasi pembayaran & ketersediaan dokter
- User menerima Kartu Selamat + Informasi Jadwal Temu

🏨 3. Booking Kamar Rawat Inap
- User mengisi Form Booking Kamar
- Admin mengecek kamar yang tersedia
- Jika kamar kosong → user menerima Kartu Selamat + Info Kamar
