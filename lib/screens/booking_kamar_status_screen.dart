import 'package:flutter/material.dart';

enum BookingStatus { pending, approved }

class BookingKamarStatusScreen extends StatelessWidget {
  static const Color kPrimaryColor = Color(0xFF0D99FF);
  static const Color kPrimaryDark = Color(0xFF004C91);
  static const Color kTextDark = Color(0xFF002C47);
  static const Color kBackgroundSoft = Color(0xFFE8F5FF);

  final BookingStatus status;
  final String namaPasien;
  final String kelasKamar;
  final String tanggalCheckIn;
  final String infoKamar;

  const BookingKamarStatusScreen({
    super.key,
    this.status = BookingStatus.pending,
    this.namaPasien = 'Nama Pasien',
    this.kelasKamar = 'Kelas 1',
    this.tanggalCheckIn = '12-01-2025 • 09.00',
    this.infoKamar = 'Belum ada kamar yang ditentukan',
  });

  @override
  Widget build(BuildContext context) {
    final bool isApproved = status == BookingStatus.approved;

    return Scaffold(
      backgroundColor: kBackgroundSoft,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: kTextDark,
        centerTitle: true,
        title: const Text(
          'Status Booking Kamar',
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
              const SizedBox(height: 8),
              Icon(
                isApproved ? Icons.verified_user : Icons.hourglass_bottom,
                size: 60,
                color: isApproved ? kPrimaryColor : Colors.orangeAccent,
              ),
              const SizedBox(height: 12),
              Text(
                isApproved
                    ? 'Selamat! Kamar rawat inap Anda sudah tersedia.'
                    : 'Permintaan booking kamar sedang dicek oleh admin.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: kTextDark,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                isApproved
                    ? 'Silakan datang sesuai jadwal check-in dan tunjukkan kartu ini.'
                    : 'Admin akan mengecek ketersediaan kamar dan menghubungi Anda untuk konfirmasi.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 20),
              _detailCard(isApproved),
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
                    'Kembali',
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

  Widget _detailCard(bool isApproved) {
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
          _row('Nama Pasien', namaPasien),
          _row('Kelas Kamar', kelasKamar),
          _row('Jadwal Check-In', tanggalCheckIn),
          const SizedBox(height: 8),
          if (isApproved) ...[
            const Divider(height: 24),
            _row('Info Kamar', infoKamar),
          ],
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
