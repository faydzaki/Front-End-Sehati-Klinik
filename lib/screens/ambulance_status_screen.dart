import 'package:flutter/material.dart';

class AmbulanceStatusScreen extends StatelessWidget {
  static const Color kPrimaryColor = Color(0xFF0D99FF);
  static const Color kPrimaryDark = Color(0xFF004C91);
  static const Color kTextDark = Color(0xFF002C47);
  static const Color kBackgroundSoft = Color(0xFFE8F5FF);

  final String namaPemesan;
  final String lokasiJemput;
  final String nomorTelepon; // masih ada, tapi tidak ditampilkan

  const AmbulanceStatusScreen({
    super.key,
    this.namaPemesan = 'Nama Pemesan',
    this.lokasiJemput = 'Lokasi jemput',
    this.nomorTelepon = '-',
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
          'Status Ambulance',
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
              _headerCard(),
              const SizedBox(height: 20),
              _stepIndicator(),
              const SizedBox(height: 20),
              _detailCard(),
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

  Widget _headerCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: const [
          CircleAvatar(
            radius: 26,
            backgroundColor: kPrimaryColor,
            child: Icon(Icons.emergency, color: Colors.white, size: 28),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Permintaan ambulance sedang menunggu konfirmasi admin rumah sakit. '
              'Silakan tunggu beberapa saat.',
              style: TextStyle(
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

  Widget _stepIndicator() {
    Widget step(String label, bool active) {
      return Column(
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: active ? kPrimaryColor : Colors.grey.shade300,
            child: Icon(
              active ? Icons.check : Icons.circle,
              size: 14,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: active ? kPrimaryDark : Colors.grey.shade500,
              fontSize: 11,
              fontWeight: active ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        step('Permintaan\nditerima', true),
        Container(
          width: 40,
          height: 2,
          color: Colors.grey.shade300,
        ),
        step('Menunggu\nkonfirmasi', true),
        Container(
          width: 40,
          height: 2,
          color: Colors.grey.shade300,
        ),
        step('Ambulance\nOTW', false),
      ],
    );
  }

  Widget _detailCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Detail Permintaan',
            style: TextStyle(
              color: kTextDark,
              fontWeight: FontWeight.w700,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 8),
          _row('Nama pemesan', namaPemesan),
          // Baris No. Telepon DIHAPUS dari tampilan
          _row('Lokasi jemput', lokasiJemput),
          const SizedBox(height: 8),
          Text(
            'Silakan tunggu, admin rumah sakit sedang memproses permintaan Anda. '
            'Informasi lebih lanjut akan ditampilkan di aplikasi.',
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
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