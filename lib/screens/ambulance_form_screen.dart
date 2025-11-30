import 'package:flutter/material.dart';
import 'ambulance_status_screen.dart';

class AmbulanceFormScreen extends StatefulWidget {
  const AmbulanceFormScreen({super.key});

  @override
  State<AmbulanceFormScreen> createState() => _AmbulanceFormScreenState();
}

class _AmbulanceFormScreenState extends State<AmbulanceFormScreen> {
  static const Color kPrimaryColor = Color(0xFF0D99FF);
  static const Color kPrimaryDark = Color(0xFF004C91);
  static const Color kTextDark = Color(0xFF002C47);
  static const Color kBackgroundSoft = Color(0xFFE8F5FF);

  final _namaController = TextEditingController();
  final _teleponController = TextEditingController();
  final _alamatController = TextEditingController();
  final _catatanController = TextEditingController();

  @override
  void dispose() {
    _namaController.dispose();
    _teleponController.dispose();
    _alamatController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  void _kirimPermintaan() {
    if (_namaController.text.isEmpty ||
        _teleponController.text.isEmpty ||
        _alamatController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nama, telepon, dan lokasi jemput wajib diisi.'),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text(
            'Kirim Permintaan Ambulance?',
            style: TextStyle(
              color: kTextDark,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            'Permintaan Anda akan diteruskan ke admin rumah sakit. '
            'Admin akan menghubungi Anda untuk konfirmasi dan detail kedatangan.',
            style: TextStyle(color: Colors.grey.shade800, fontSize: 13),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Batal',
                style: TextStyle(color: kPrimaryColor),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              onPressed: () {
                Navigator.pop(context); // close dialog
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AmbulanceStatusScreen(
                      namaPemesan: _namaController.text,
                      lokasiJemput: _alamatController.text,
                      nomorTelepon: _teleponController.text,
                    ),
                  ),
                );
              },
              child: const Text('Kirim'),
            ),
          ],
        );
      },
    );
  }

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
          'Permintaan Ambulance',
          style: TextStyle(
            color: kTextDark,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _infoHeader(),
                    const SizedBox(height: 16),
                    _sectionTitle('Data Pemesan'),
                    const SizedBox(height: 8),
                    _card(
                      child: Column(
                        children: [
                          _textField(
                            controller: _namaController,
                            label: 'Nama Pemesan',
                            hint: 'Masukkan nama lengkap',
                            icon: Icons.person_outline,
                          ),
                          const SizedBox(height: 12),
                          _textField(
                            controller: _teleponController,
                            label: 'No. Telepon',
                            hint: 'Nomor aktif yang dapat dihubungi',
                            icon: Icons.phone_outlined,
                            keyboardType: TextInputType.phone,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    _sectionTitle('Lokasi Jemput'),
                    const SizedBox(height: 8),
                    _card(
                      child: Column(
                        children: [
                          _textField(
                            controller: _alamatController,
                            label: 'Alamat Lengkap',
                            hint: 'Nama jalan, patokan, dll.',
                            icon: Icons.location_on_outlined,
                            maxLines: 3,
                          ),
                          const SizedBox(height: 12),
                          _textField(
                            controller: _catatanController,
                            label: 'Catatan (Opsional)',
                            hint: 'Keluhan singkat, kondisi pasien, dsb.',
                            icon: Icons.note_alt_outlined,
                            maxLines: 3,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 12,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      gradient: const LinearGradient(
                        colors: [kPrimaryColor, kPrimaryDark],
                      ),
                    ),
                    child: ElevatedButton(
                      onPressed: _kirimPermintaan,
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      child: const Text(
                        'Kirim Permintaan Ambulance',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // helpers
  Widget _infoHeader() {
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
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(16)),
              gradient: LinearGradient(
                colors: [kPrimaryColor, kPrimaryDark],
              ),
            ),
            child: const Icon(
              Icons.local_hospital,
              color: Colors.white,
              size: 30,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Layanan Ambulance Klinik Sehati',
                  style: TextStyle(
                    color: kTextDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Gunakan layanan ini untuk permintaan penjemputan darurat menuju Klinik Sehati.',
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
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: kTextDark,
        fontWeight: FontWeight.w700,
        fontSize: 16,
      ),
    );
  }

  Widget _card({required Widget child}) {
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
      child: child,
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: kTextDark,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: kPrimaryColor),
            filled: true,
            fillColor: kBackgroundSoft,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(14)),
              borderSide: BorderSide(color: kPrimaryColor, width: 1.4),
            ),
          ),
        ),
      ],
    );
  }
}