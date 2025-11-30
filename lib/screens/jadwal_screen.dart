import 'package:flutter/material.dart';
import 'form_janji_screen.dart';
import 'dokter_screen.dart';
import 'profile_screen.dart';

// Model untuk orang yang dibookingkan
class BookingPerson {
  final String name;
  final String relation;

  BookingPerson({required this.name, required this.relation});
}

// Disimpan di memori sementara
final List<BookingPerson> bookingPersons = [];

class JadwalScreen extends StatelessWidget {
  const JadwalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {
        "name": "dr. Andi Prasetyo, Sp.PD",
        "speciality": "Dokter Gigi",
        "klinik": "Klinik Sehati",
        "price": "Rp 50.000"
      },
      {
        "name": "dr. Rina Kusuma, Sp.KJ",
        "speciality": "Dokter Gigi",
        "klinik": "Klinik Sehati",
        "price": "Rp 50.000"
      },
      {
        "name": "drg. Aditya Mahendra, Sp.KG",
        "speciality": "Dokter Gigi",
        "klinik": "Klinik Sehati",
        "price": "Rp 50.000"
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF9F2F3),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: const Color(0xFF0D99FF),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (i) {
          if (i == 0) {
            Navigator.pop(context);
          } else if (i == 1) {
            return;
          } else if (i == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const DokterScreen()),
            );
          } else if (i == 3) {
            Navigator.pushReplacement(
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
        child: Column(
          children: [
            // HEADER
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 12),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, size: 18),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Expanded(
                    child: Text(
                      "Pendaftaran Pemeriksaan",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0B7DBF),
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            // KARTU UTAMA
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF0B7DBF),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.medical_information,
                        color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Buat Janji Konsultasi",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          "Proses singkat, Tanpa antre",
                          style: TextStyle(
                              color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // TOMBOL KELOLA ORANG LAIN
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    side: const BorderSide(color: Color(0xFF0B7DBF)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ManageBookingPersonsScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.group_add, color: Color(0xFF0B7DBF)),
                  label: const Text(
                    "Kelola Orang yang Dibookingkan",
                    style: TextStyle(
                      color: Color(0xFF0B7DBF),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // SEARCH
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.05),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  )
                ],
              ),
              child: const TextField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Cari dokter atau spesialisasi",
                  hintStyle: TextStyle(color: Colors.grey),
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // LIST DOKTER
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, i) {
                  final it = items[i];
                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFEFF),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 54,
                              height: 54,
                              decoration: BoxDecoration(
                                color: const Color(0xFFEDEDED),
                                borderRadius: BorderRadius.circular(54),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    it["name"]!,
                                    style: const TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF0B4A78),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.medical_services_outlined,
                                        size: 16,
                                        color: Color(0xFF0B7DBF),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        it["speciality"]!,
                                        style: const TextStyle(
                                            fontSize: 12.5,
                                            color: Color(0xFF0B7DBF)),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.local_hospital_outlined,
                                        size: 16,
                                        color: Color(0xFF0B7DBF),
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        it["klinik"]!,
                                        style: const TextStyle(
                                            fontSize: 12.5,
                                            color: Color(0xFF0B7DBF)),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Jasa Konsultasi",
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      color: Color(0xFF0B7DBF),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF0B7DBF),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      it["price"]!,
                                      style: const TextStyle(
                                        fontSize: 12.5,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            SizedBox(
                              height: 36,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF0B7DBF),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8)),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 18),
                                ),
                                onPressed: () {
                                  _showBookingTargetSheet(context);
                                },
                                child: const Text(
                                  "Buat Janji",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// bottom selection sheet untuk memilih booking untuk siapa
void _showBookingTargetSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
    ),
    builder: (_) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Booking untuk siapa?",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0B4A78),
                ),
              ),
              const SizedBox(height: 8),
              const Divider(),
              ListTile(
                leading:
                    const Icon(Icons.person, color: Color(0xFF0B7DBF)),
                title: const Text("Untuk diri sendiri"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const FormJanjiScreen()),
                  );
                },
              ),
              ListTile(
                leading:
                    const Icon(Icons.group, color: Color(0xFF0B7DBF)),
                title: const Text("Untuk orang lain"),
                subtitle: Text(
                  bookingPersons.isEmpty
                      ? "Belum ada daftar orang lain"
                      : "${bookingPersons.length} orang terdaftar",
                  style: const TextStyle(fontSize: 12),
                ),
                onTap: () {
                  Navigator.pop(context);
                  if (bookingPersons.isEmpty) {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text("Belum ada data"),
                        content: const Text(
                            "Kamu belum menambahkan orang lain.\nTambahkan terlebih dahulu di menu Kelola Orang."),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Tutup"),
                          ),
                        ],
                      ),
                    );
                  } else {
                    _showSelectPersonSheet(context);
                  }
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      );
    },
  );
}

// pilih orang dari daftar
void _showSelectPersonSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
    ),
    builder: (_) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Pilih orang yang akan dibooking",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0B4A78),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 220,
                child: ListView.separated(
                  itemCount: bookingPersons.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: 6),
                  itemBuilder: (_, i) {
                    final p = bookingPersons[i];
                    return ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: const BorderSide(
                            color: Color(0xFFE0E7F0)),
                      ),
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xFFE5EDF7),
                        child: Icon(Icons.person,
                            color: Color(0xFF0B7DBF)),
                      ),
                      title: Text(p.name),
                      subtitle: Text(p.relation),
                      onTap: () {
                        // Di sini nanti bisa kirim data p ke FormJanjiScreen via argument.
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const FormJanjiScreen()),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

// Manage orang yang ingin dibboking
class ManageBookingPersonsScreen extends StatefulWidget {
  const ManageBookingPersonsScreen({super.key});

  @override
  State<ManageBookingPersonsScreen> createState() =>
      _ManageBookingPersonsScreenState();
}

class _ManageBookingPersonsScreenState
    extends State<ManageBookingPersonsScreen> {
  final TextEditingController nameC = TextEditingController();
  final TextEditingController relationC = TextEditingController();

  void _addPerson() {
    if (nameC.text.trim().isEmpty) return;
    bookingPersons.add(
      BookingPerson(
        name: nameC.text.trim(),
        relation: relationC.text.trim().isEmpty
            ? "Keluarga / Teman"
            : relationC.text.trim(),
      ),
    );
    nameC.clear();
    relationC.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF0B7DBF),
        title: const Text(
          "Kelola Orang",
          style: TextStyle(
            color: Color(0xFF0B7DBF),
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Tambah Orang yang Akan Dibooking",
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: Color(0xFF0B4A78),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: nameC,
              decoration: const InputDecoration(
                labelText: "Nama lengkap",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: relationC,
              decoration: const InputDecoration(
                labelText: "Hubungan (contoh: Ibu, Anak, Teman)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0B7DBF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: _addPerson,
                icon: const Icon(Icons.add),
                label: const Text(
                  "Tambah ke Daftar",
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "Daftar Orang",
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: Color(0xFF0B4A78),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: bookingPersons.isEmpty
                  ? const Center(
                      child: Text(
                        "Belum ada orang yang ditambahkan.",
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.separated(
                      itemCount: bookingPersons.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(height: 8),
                      itemBuilder: (_, i) {
                        final p = bookingPersons[i];
                        return Dismissible(
                          key: ValueKey(p.name + p.relation + i.toString()),
                          direction: DismissDirection.endToStart,
                          onDismissed: (_) {
                            bookingPersons.removeAt(i);
                            setState(() {});
                          },
                          background: Container(
                            alignment: Alignment.centerRight,
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: Colors.red.shade400,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.delete,
                                color: Colors.white),
                          ),
                          child: ListTile(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              side: const BorderSide(
                                  color: Color(0xFFE0E7F0)),
                            ),
                            leading: const CircleAvatar(
                              backgroundColor: Color(0xFFE5EDF7),
                              child: Icon(Icons.person,
                                  color: Color(0xFF0B7DBF)),
                            ),
                            title: Text(p.name),
                            subtitle: Text(p.relation),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
