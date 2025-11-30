import 'package:flutter/material.dart';

import 'jadwal_screen.dart';
import 'dokter_screen.dart';
import 'profile_screen.dart';
import 'booking_kamar_screen.dart';
import 'ambulance_form_screen.dart';
import 'riwayat_pesanan_screen.dart';
import 'emergency_call.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    // DATA DUMMY
    final List<Map<String, String>> appointments = [
      {
        "name": "Dr. Evan Kurnniawan",
        "speciality": "Konsultasi Lambung",
        "date": "Senin, 26 July",
        "time": "09.00 – 10.00",
        "image": "assets/images/dokterr.jpg"
      },
      {
        "name": "Dr. Agus Setiawan",
        "speciality": "Pemeriksaan Umum",
        "date": "Rabu, 28 July",
        "time": "14.00 – 15.00",
        "image": "assets/images/dokterr.jpg"
      },
      {
        "name": "Dr. Clara Wijaya",
        "speciality": "Psikolog Anak",
        "date": "Kamis, 29 July",
        "time": "10.30 – 11.30",
        "image": "assets/images/dokterr.jpg"
      },
    ];
    final appts = appointments.take(2).toList();

    final List<Map<String, String>> doctors = List.generate(10, (i) {
      final names = [
        "Dr. Evan Kurnniawan",
        "Dr. Agus Setiawan",
        "Dr. Clara Wijaya",
        "Dr. Rian Nugraha",
        "Dr. Indah Permatasari",
        "Dr. Budi Santoso",
        "Dr. Laila Fadhilah",
        "Dr. Ahmad Rizal",
        "Dr. Dita Putri",
        "Dr. Wira Anggara"
      ];
      final specs = [
        "Dentist",
        "Dermatologist",
        "Neurologist",
        "Pediatrician",
        "Cardiologist",
        "ENT Specialist",
        "General Doctor",
        "Orthopedic",
        "Psychiatrist",
        "Gynecologist"
      ];
      return {
        "name": names[i],
        "speciality": specs[i],
        "experience": "${3 + i} Tahun",
        "image": "assets/images/dokterr.jpg",
      };
    });

    final filteredDoctors = selectedFilter == 'All'
        ? doctors
        : doctors.where((d) => d['speciality'] == selectedFilter).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFF0D99FF),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (i) {
          if (i == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const JadwalScreen()),
            );
          } else if (i == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const DokterScreen()),
            );
          } else if (i == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today), label: "Jadwal"),
          BottomNavigationBarItem(
              icon: Icon(Icons.group_outlined), label: "Dokter"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: "Profile"),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.location_on, color: Color(0xFF0D99FF)),
                        SizedBox(width: 8),
                        _HeaderText(),
                      ],
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const RiwayatPesananScreen(),
                              ),
                            );
                          },
                          icon: const Icon(
                            Icons.receipt_long_outlined,
                            color: Color(0xFF0D99FF),
                          ),
                          tooltip: 'Riwayat Pesanan',
                        ),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE6F3FF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.notifications_none,
                            color: Color(0xFF0D99FF),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // KARTU ANTRIAN LEBAR
                _QueueCard(),

                const SizedBox(height: 14),

                // QUICK ACTIONS + EMERGENCY
                Row(
                  children: [
                    // grid 2x2
                    Expanded(
                      flex: 3,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: _quickActionCard(
                                  icon: Icons.event_available_outlined,
                                  label: "Buat Janji",
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => const JadwalScreen(),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _quickActionCard(
                                  icon: Icons.bed_outlined,
                                  label: "Pesan Kamar",
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            const BookingKamarScreen(),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: _quickActionCard(
                                  icon: Icons.local_hospital_outlined,
                                  label: "Ambulance",
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            const AmbulanceFormScreen(),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _quickActionCard(
                                  icon: Icons.account_balance_wallet_outlined,
                                  label: "Riwayat & Pembayaran",
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            const RiwayatPesananScreen(),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    // kartu Emergency tinggi
                    Expanded(
                      flex: 2,
                      child: _emergencyCard(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const EmergencyCallScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                // APPOINTMENT
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      "Pertemuan yang akan datang",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF002C47),
                      ),
                    ),
                    Text(
                      "Lihat semua",
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF0D99FF),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // SLIDER APPOINTMENT
                SizedBox(
                  height: 140,
                  child: PageView.builder(
                    controller: PageController(viewportFraction: 0.9),
                    itemCount: appts.length,
                    itemBuilder: (context, i) =>
                        _AppointmentCard(item: appts[i]),
                  ),
                ),

                const SizedBox(height: 18),

                // FILTER
                const Text(
                  "Temukan dokter anda!",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF002C47),
                  ),
                ),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _filterChip("All"),
                      const SizedBox(width: 8),
                      _filterChip("Dentist"),
                      const SizedBox(width: 8),
                      _filterChip("Dermatologist"),
                      const SizedBox(width: 8),
                      _filterChip("Cardiologist"),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // LIST DOKTER
                Column(
                  children: filteredDoctors.map((doc) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.grey.shade200),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.06),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          )
                        ],
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundImage: AssetImage(doc["image"]!),
                            onBackgroundImageError: (_, __) =>
                                debugPrint("Gagal memuat ${doc["image"]}"),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  doc["name"]!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF002C47),
                                  ),
                                ),
                                Text(
                                  doc["speciality"]!,
                                  style: const TextStyle(
                                      color: Colors.black54, fontSize: 13),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    _experienceTag(doc["experience"]!),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helpers UI
  Widget _filterChip(String label) {
    final active = selectedFilter == label;
    return GestureDetector(
      onTap: () => setState(() => selectedFilter = label),
      child: _filterTag(label, active),
    );
  }

  static Widget _filterTag(String label, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: active ? const Color(0xFFE6F3FF) : Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: active ? const Color(0xFF0D99FF) : const Color(0xFFCBD6E2),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: active ? const Color(0xFF0D99FF) : const Color(0xFF4A5568),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static Widget _experienceTag(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: const BoxDecoration(
        color: Color(0xFFF2F5F9),
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      child: Row(
        children: [
          const Icon(Icons.badge, color: Colors.grey, size: 14),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
    );
  }

  static Widget _quickActionCard({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      elevation: 0,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          height: 86,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE4ECF4)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: const Color(0xFF0D99FF), size: 26),
              const SizedBox(height: 6),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF1E3A5F),
                  fontWeight: FontWeight.w700,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _emergencyCard({required VoidCallback onTap}) {
    return Material(
      color: const Color(0xFFE74C3C),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: SizedBox(
          height: 184,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(Icons.emergency_share, color: Colors.white, size: 38),
              SizedBox(height: 10),
              Text(
                "Emergency",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  letterSpacing: .3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderText extends StatelessWidget {
  const _HeaderText();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "M. Zacky Alvansyah",
          style: TextStyle(
            color: Color(0xFF002C47),
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          "Depok, Indonesia",
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF0D99FF),
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _QueueCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
      decoration: BoxDecoration(
        color: const Color(0xFF0D99FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          _QueueRow(
            icon: Icons.people,
            text: "Antrian Anda Saat Ini  :  #10",
          ),
          SizedBox(height: 10),
          _QueueRow(
            icon: Icons.access_time,
            text: "Perkiraan Waktu : 09.00 PM",
          ),
        ],
      ),
    );
  }
}

class _QueueRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _QueueRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white, size: 18),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _AppointmentCard extends StatelessWidget {
  final Map<String, String> item;
  const _AppointmentCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF0D99FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: Colors.white.withOpacity(0.3),
            backgroundImage: AssetImage(item["image"]!),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Spacer(),
                    Icon(Icons.more_horiz, color: Colors.white, size: 22),
                  ],
                ),
                Text(
                  item["name"]!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
                Text(
                  item["speciality"]!,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      size: 14,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      item["date"]!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Icon(
                      Icons.access_time,
                      size: 14,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      item["time"]!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
