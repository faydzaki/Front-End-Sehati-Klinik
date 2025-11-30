import 'package:flutter/material.dart';

class AppointmentSuccessScreen extends StatelessWidget {
  static const Color kPrimaryColor = Color(0xFF0D99FF);
  static const Color kPrimaryDark = Color(0xFF004C91);
  static const Color kTextDark = Color(0xFF002C47);
  static const Color kBackgroundSoft = Color(0xFFE8F5FF);

  final String doctorName;
  final String speciality;
  final String dateTime;
  final String queueNumber;

  const AppointmentSuccessScreen({
    super.key,
    this.doctorName = 'Dr. Evan Kurniawan',
    this.speciality = 'Konsultasi Lambung',
    this.dateTime = 'Senin, 26 Juli 2025 • 09.00 - 10.00',
    this.queueNumber = 'A-021',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundSoft,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: kTextDark,
        centerTitle: true,
        title: const Text(
          'Janji Temu Berhasil',
          style: TextStyle(
            color: kTextDark,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 12),
              CircleAvatar(
                radius: 34,
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.check_circle,
                  color: kPrimaryColor,
                  size: 50,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Selamat! Janji temu Anda berhasil dibuat.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: kTextDark,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Tunjukkan kartu ini saat datang ke rumah sakit.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 20),
              _cardDetail(),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Kembali ke Beranda',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _cardDetail() {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: kBackgroundSoft,
                ),
                child: const Icon(Icons.person_outline,
                    color: kPrimaryDark, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctorName,
                      style: const TextStyle(
                        color: kTextDark,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      speciality,
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          _row('Tanggal & Waktu', dateTime),
          _row('Nomor Antrian', queueNumber),
          _row('Lokasi', 'RS Emora Sehat, Poli Spesialis'),
        ],
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 12,
              ),
            ),
          ),
          const Text(':  '),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: kTextDark,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
