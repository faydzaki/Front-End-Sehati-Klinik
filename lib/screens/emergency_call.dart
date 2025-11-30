import 'package:flutter/material.dart';

class EmergencyCallScreen extends StatelessWidget {
  const EmergencyCallScreen({super.key});

  // THEME
  static const Color kPrimaryColor = Color(0xFF0D99FF);
  static const Color kPrimaryDark = Color(0xFF004C91);
  static const Color kTextDark = Color(0xFF002C47);
  static const Color kBackgroundSoft = Color(0xFFE8F5FF);
  static const Color kDanger = Color(0xFFE74C3C);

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
          'Situasi Darurat',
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
                    _headerInfo(),
                    const SizedBox(height: 20),
                    _bigEmergencyButton(context),
                    const SizedBox(height: 20),
                    const Text(
                      'Nomor Penting',
                      style: TextStyle(
                        color: kTextDark,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _card(
                      child: Column(
                        children: [
                          _contactTile(
                            icon: Icons.local_hospital_outlined,
                            title: 'Call Center Klinik Sehati',
                            subtitle: '021-1234-5678',
                            color: kPrimaryDark,
                            onTap: () {
                              _showInfoDialog(
                                context,
                                'Call Center Klinik Sehati',
                                'Nanti tombol ini bisa dihubungkan dengan panggilan telepon langsung ke call center Klinik Sehati.',
                              );
                            },
                          ),
                          const Divider(),
                          _contactTile(
                            icon: Icons.emergency,
                            title: 'Ambulance Klinik Sehati',
                            subtitle: '0812-0000-9999',
                            color: kDanger,
                            onTap: () {
                              _showInfoDialog(
                                context,
                                'Ambulance Klinik Sehati',
                                'Dalam versi final, tombol ini dapat langsung menelpon nomor ambulance Klinik Sehati.',
                              );
                            },
                          ),
                          const Divider(),
                          _contactTile(
                            icon: Icons.phone_in_talk_outlined,
                            title: 'Nomor Darurat Nasional',
                            subtitle: '112',
                            color: Colors.deepPurple,
                            onTap: () {
                              _showInfoDialog(
                                context,
                                'Nomor Darurat 112',
                                'Gunakan 112 untuk kondisi gawat darurat yang mengancam jiwa (kebakaran, kecelakaan berat, dsb.).',
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Langkah Pertama yang Disarankan',
                      style: TextStyle(
                        color: kTextDark,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _card(
                      child: Column(
                        children: const [
                          _StepItem(
                            number: '1',
                            title: 'Tetap tenang & amankan diri',
                            desc:
                                'Pastikan Anda dan pasien berada di tempat yang aman dari bahaya lain.',
                          ),
                          SizedBox(height: 10),
                          _StepItem(
                            number: '2',
                            title: 'Periksa respon & napas pasien',
                            desc:
                                'Jika pasien tidak sadar atau sulit bernapas, segera hubungi layanan darurat.',
                          ),
                          SizedBox(height: 10),
                          _StepItem(
                            number: '3',
                            title: 'Segera hubungi petugas',
                            desc:
                                'Gunakan tombol panggilan darurat di atas atau hubungi nomor darurat terdekat.',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================== WIDGET HELPER ==================

  Widget _headerInfo() {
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
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: kDanger,
            ),
            child: const Icon(
              Icons.warning_amber_rounded,
              color: Colors.white,
              size: 32,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Gunakan hanya untuk kondisi darurat.',
                  style: TextStyle(
                    color: kTextDark,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Contoh: kesadaran menurun, sesak napas berat, nyeri dada hebat, perdarahan masif, atau kecelakaan serius.',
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

  Widget _bigEmergencyButton(BuildContext context) {
    return Center(
      child: Container(
        width: double.infinity,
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
            const Text(
              'Panggilan Darurat Utama',
              style: TextStyle(
                color: kTextDark,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Tekan tombol di bawah ini untuk menghubungi petugas Klinik Sehati pada kondisi gawat darurat.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black54,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: 200,
              height: 200,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: kDanger.withOpacity(0.15),
                    ),
                  ),
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: kDanger.withOpacity(0.25),
                    ),
                  ),
                  SizedBox(
                    width: 110,
                    height: 110,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kDanger,
                        foregroundColor: Colors.white,
                        shape: const CircleBorder(),
                        elevation: 4,
                        shadowColor: kDanger.withOpacity(0.5),
                      ),
                      onPressed: () {
                        _showInfoDialog(
                          context,
                          'Panggilan Darurat',
                          'Pada implementasi penuh, tombol ini akan langsung menghubungi layanan darurat Klinik Sehati / nomor 112.\n\n'
                          'Untuk saat ini, fitur masih berupa tampilan front-end.',
                        );
                      },
                      child: const Text(
                        'SOS',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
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

  Widget _contactTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        radius: 22,
        backgroundColor: kBackgroundSoft,
        child: Icon(icon, color: color),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: kTextDark,
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          color: Colors.grey.shade700,
          fontSize: 12,
        ),
      ),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
    );
  }

  static void _showInfoDialog(
      BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text(
            title,
            style: const TextStyle(
              color: kTextDark,
              fontWeight: FontWeight.w700,
            ),
          ),
          content: Text(
            message,
            style: TextStyle(
              color: Colors.grey.shade800,
              fontSize: 13,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Tutup',
                style: TextStyle(color: kPrimaryColor),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _StepItem extends StatelessWidget {
  final String number;
  final String title;
  final String desc;

  const _StepItem({
    required this.number,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: EmergencyCallScreen.kPrimaryColor,
          child: Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: EmergencyCallScreen.kTextDark,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                desc,
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
