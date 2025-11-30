import 'package:flutter/material.dart';

import 'ambulance_status_screen.dart';
import 'appointment_success_screen.dart';
import 'booking_kamar_status_screen.dart';

class RiwayatPesananScreen extends StatefulWidget {
  const RiwayatPesananScreen({super.key});

  @override
  State<RiwayatPesananScreen> createState() => _RiwayatPesananScreenState();
}

class _RiwayatPesananScreenState extends State<RiwayatPesananScreen>
    with SingleTickerProviderStateMixin {
  static const Color kPrimaryColor = Color(0xFF0D99FF);
  static const Color kPrimaryDark = Color(0xFF004C91);
  static const Color kTextDark = Color(0xFF002C47);
  static const Color kBackgroundSoft = Color(0xFFE8F5FF);

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundSoft,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: kTextDark,
        title: const Text(
          'Riwayat Pesanan',
          style: TextStyle(
            color: kTextDark,
            fontWeight: FontWeight.w600,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: kPrimaryColor,
          labelColor: kPrimaryDark,
          unselectedLabelColor: Colors.grey,
          tabs: const [
            Tab(text: 'Ambulance'),
            Tab(text: 'Janji Temu'),
            Tab(text: 'Booking Kamar'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _listAmbulance(context),
          _listJanjiTemu(context),
          _listBookingKamar(context),
        ],
      ),
    );
  }

  Widget _listAmbulance(BuildContext context) {
    // Dummy data
    final items = [
      {
        'nama': 'Budi Santoso',
        'lokasi': 'Jl. Merdeka No. 10',
        'status': 'Menunggu konfirmasi',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final item = items[i];
        return _cardItem(
          title: item['nama'] ?? '',
          subtitle: item['lokasi'] ?? '',
          status: item['status'] ?? '',
          icon: Icons.emergency,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AmbulanceStatusScreen(
                  namaPemesan: item['nama'] ?? '',
                  lokasiJemput: item['lokasi'] ?? '',
                  nomorTelepon: '-',
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _listJanjiTemu(BuildContext context) {
    final items = [
      {
        'doctor': 'Dr. Evan Kurniawan',
        'spec': 'Konsultasi Lambung',
        'date': 'Senin, 26 Juli 2025',
        'time': '09.00 - 10.00',
        'status': 'Selesai',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final item = items[i];
        final dt = '${item['date']} • ${item['time']}';
        return _cardItem(
          title: item['doctor'] ?? '',
          subtitle: dt,
          status: item['status'] ?? '',
          icon: Icons.medical_services_outlined,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AppointmentSuccessScreen(
                  doctorName: item['doctor'] ?? '',
                  speciality: item['spec'] ?? '',
                  dateTime: dt,
                  queueNumber: 'A-021',
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _listBookingKamar(BuildContext context) {
    final items = [
      {
        'nama': 'Budi Santoso',
        'kelas': 'Kelas 1',
        'tanggal': '12-01-2025',
        'jam': '09.00',
        'status': 'Pending',
      },
      {
        'nama': 'Siti Rahma',
        'kelas': 'VIP',
        'tanggal': '10-01-2025',
        'jam': '14.00',
        'status': 'Disetujui',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final item = items[i];
        final dt = '${item['tanggal']} • ${item['jam']}';
        final statusString = item['status'] ?? '';
        final isApproved = statusString.toLowerCase().contains('setuju');

        return _cardItem(
          title: item['nama'] ?? '',
          subtitle: '$dt • ${item['kelas']}',
          status: statusString,
          icon: Icons.bed_outlined,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BookingKamarStatusScreen(
                  status: isApproved
                      ? BookingStatus.approved
                      : BookingStatus.pending,
                  namaPasien: item['nama'] ?? '',
                  kelasKamar: item['kelas'] ?? '',
                  tanggalCheckIn: dt,
                  infoKamar:
                      isApproved ? 'Kamar VIP-02, Lantai 3' : 'Menunggu admin',
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _cardItem({
    required String title,
    required String subtitle,
    required String status,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: kBackgroundSoft,
          child: Icon(icon, color: kPrimaryDark),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: kTextDark,
            fontWeight: FontWeight.w700,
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
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.circle,
              size: 10,
              color: status.toLowerCase().contains('selesai') ||
                      status.toLowerCase().contains('setuju')
                  ? Colors.green
                  : Colors.orange,
            ),
            const SizedBox(height: 4),
            Text(
              status,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
