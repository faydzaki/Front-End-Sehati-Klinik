import 'package:flutter/material.dart';
import 'booking_kamar_status_screen.dart';

class BookingKamarScreen extends StatefulWidget {
  const BookingKamarScreen({super.key});

  @override
  State<BookingKamarScreen> createState() => _BookingKamarScreenState();
}

class _BookingKamarScreenState extends State<BookingKamarScreen> {
  // THEME COLORS
  static const Color kPrimaryColor = Color(0xFF0D99FF);
  static const Color kPrimaryDark = Color(0xFF004C91);
  static const Color kTextDark = Color(0xFF002C47);
  static const Color kBackgroundSoft = Color(0xFFE8F5FF);

  // GREY COLORS
  static const Color kGrey300 = Color(0xFFE0E0E0);
  static const Color kGrey500 = Color(0xFF9E9E9E);
  static const Color kGrey600 = Color(0xFF757575);
  static const Color kGrey700 = Color(0xFF616161);
  static const Color kGrey800 = Color(0xFF424242);

  // FORM CONTROLLERS
  final TextEditingController _namaPasienController = TextEditingController();
  final TextEditingController _nikController = TextEditingController();
  final TextEditingController _umurController = TextEditingController();
  final TextEditingController _teleponController = TextEditingController();
  final TextEditingController _catatanController = TextEditingController();

  // STATE LAIN
  String _jenisKelamin = 'Laki-laki';
  String _kelasKamar = 'Kelas 1';
  String _tipeKasur = 'Single Bed';
  String _lantai = 'Lantai 1';
  int _lamaMenginap = 3;

  DateTime? _tanggalCheckIn;
  TimeOfDay? _jamCheckIn;

  bool _includeSarapan = true;
  bool _includePendamping = false;
  bool _includeAsuransi = false;

  @override
  void dispose() {
    _namaPasienController.dispose();
    _nikController.dispose();
    _umurController.dispose();
    _teleponController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  // ================== LOGIKA PERHITUNGAN ==================

  int _getHargaPerMalam() {
    switch (_kelasKamar) {
      case 'VIP':
        return 1200000;
      case 'VVIP':
        return 1800000;
      case 'Kelas 1':
        return 800000;
      case 'Kelas 2':
        return 600000;
      case 'Kelas 3':
        return 400000;
      default:
        return 800000;
    }
  }

  int _getBiayaTambahan() {
    int tambahan = 0;
    if (_includeSarapan) tambahan += 50000 * _lamaMenginap;
    if (_includePendamping) tambahan += 150000 * _lamaMenginap;
    if (_includeAsuransi) tambahan += 100000;
    return tambahan;
  }

  int _getDiskon() {
    final totalKamar = _getHargaPerMalam() * _lamaMenginap;
    // Diskon jika menginap lebih dari 5 hari
    if (_lamaMenginap >= 5) {
      return (totalKamar * 0.1).round(); // 10%
    }
    return 0;
  }

  int _getTotal() {
    final kamar = _getHargaPerMalam() * _lamaMenginap;
    final tambahan = _getBiayaTambahan();
    final diskon = _getDiskon();
    return kamar + tambahan - diskon;
  }

  String _formatRupiah(int value) {
    final s = value.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(s[i]);
    }
    return 'Rp ${buffer.toString()}';
  }

  // ================== PICKER TANGGAL & JAM ==================

  Future<void> _pilihTanggal() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _tanggalCheckIn ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 1),
      helpText: 'Pilih Tanggal Check-In',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: kPrimaryColor,
              onPrimary: Colors.white,
              onSurface: kTextDark,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _tanggalCheckIn = picked;
      });
    }
  }

  Future<void> _pilihJam() async {
    final now = TimeOfDay.now();
    final picked = await showTimePicker(
      context: context,
      initialTime: _jamCheckIn ?? now,
      helpText: 'Pilih Jam Check-In',
      builder: (context, child) {
        // Tanpa konfigurasi tambahan supaya kompatibel di banyak versi
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: kPrimaryColor,
              onPrimary: Colors.white,
              onSurface: kTextDark,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _jamCheckIn = picked;
      });
    }
  }

  // ================== KONFIRMASI PERMINTAAN BOOKING ==================

  void _kirimPermintaanBooking() {
    // Validasi sederhana
    if (_namaPasienController.text.isEmpty ||
        _nikController.text.isEmpty ||
        _umurController.text.isEmpty ||
        _teleponController.text.isEmpty ||
        _tanggalCheckIn == null ||
        _jamCheckIn == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Lengkapi data pasien, kontak, dan jadwal check-in terlebih dahulu.',
          ),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) {
        final total = _getTotal();
        return AlertDialog(
          title: const Text(
            'Kirim Permintaan Booking?',
            style: const TextStyle(
              color: kTextDark,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildRowDialog('Nama Pasien', _namaPasienController.text),
                _buildRowDialog('Kelas Kamar', _kelasKamar),
                _buildRowDialog('Lama Menginap', '$_lamaMenginap hari'),
                _buildRowDialog('Check-In', _getCheckInText()),
                const SizedBox(height: 8),
                Divider(),
                const Text(
                  'Perkiraan Biaya',
                  style: TextStyle(
                    color: kTextDark,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatRupiah(total),
                  style: const TextStyle(
                    color: kPrimaryDark,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Ini adalah estimasi biaya. Tarif final dan ketersediaan kamar akan dikonfirmasi oleh admin rumah sakit.',
                  style: const TextStyle(
                    color: kGrey700,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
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
                Navigator.pop(context); // tutup dialog konfirmasi

                // Di sini nanti bisa dipanggil API untuk kirim ke backend.
                // Untuk sekarang tampilkan dialog "permintaan dikirim".
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      icon: const Icon(
                        Icons.check_circle_outline,
                        color: kPrimaryColor,
                        size: 40,
                      ),
                      title: const Text(
                        'Permintaan Terkirim',
                        style: TextStyle(
                          color: kTextDark,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      content: Text(
                        'Permintaan booking kamar sudah dikirim ke admin.\n\n'
                        'Admin akan mengecek ketersediaan kamar terlebih dahulu '
                        'dan menghubungi Anda untuk konfirmasi selanjutnya. '
                        'Silakan cek riwayat pemesanan atau notifikasi aplikasi.',
                        style: const TextStyle(
                          color: kGrey800,
                          fontSize: 13,
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context); // tutup dialog success
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => BookingKamarStatusScreen(
                                  status: BookingStatus.pending,
                                  namaPasien: _namaPasienController.text,
                                  kelasKamar: _kelasKamar,
                                  tanggalCheckIn: _getCheckInText(),
                                  infoKamar: 'Belum ada kamar yang ditentukan',
                                ),
                              ),
                            );
                          },
                          child: const Text(
                            'Lihat Status Booking',
                            style: TextStyle(color: kPrimaryColor),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
              child: const Text('Kirim Permintaan'),
            ),
          ],
        );
      },
    );
  }

  String _getCheckInText() {
    if (_tanggalCheckIn == null || _jamCheckIn == null) {
      return 'Belum dipilih';
    }
    final t = _tanggalCheckIn!;
    final time = _jamCheckIn!;
    final formattedDate = '${t.day.toString().padLeft(2, '0')}-'
        '${t.month.toString().padLeft(2, '0')}-${t.year}';
    final formattedTime =
        '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
    return '$formattedDate • $formattedTime';
  }

  // ================== BUILD UI ==================

  @override
  Widget build(BuildContext context) {
    final total = _getTotal();

    return Scaffold(
      backgroundColor: kBackgroundSoft,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: kTextDark,
        centerTitle: true,
        title: const Text(
          'Pesan Kamar',
          style: TextStyle(
            color: kTextDark,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Konten scrollable
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeaderInfo(),
                    const SizedBox(height: 16),
                    _buildStepIndicator(),
                    const SizedBox(height: 16),

                    // ========== INFORMASI PASIEN ==========
                    _buildSectionTitle('Informasi Pasien'),
                    const SizedBox(height: 8),
                    _buildCard(
                      child: Column(
                        children: [
                          _buildTextField(
                            controller: _namaPasienController,
                            label: 'Nama Pasien',
                            hint: 'Masukkan nama lengkap pasien',
                            icon: Icons.person_outline,
                          ),
                          const SizedBox(height: 12),
                          _buildTextField(
                            controller: _nikController,
                            label: 'NIK',
                            hint: 'Masukkan NIK pasien',
                            icon: Icons.credit_card,
                            keyboardType: TextInputType.number,
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: _buildTextField(
                                  controller: _umurController,
                                  label: 'Umur',
                                  hint: 'Tahun',
                                  icon: Icons.cake_outlined,
                                  keyboardType: TextInputType.number,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildDropdownField(
                                  label: 'Jenis Kelamin',
                                  icon: Icons.wc,
                                  value: _jenisKelamin,
                                  items: const [
                                    'Laki-laki',
                                    'Perempuan',
                                  ],
                                  onChanged: (value) {
                                    if (value != null) {
                                      setState(() {
                                        _jenisKelamin = value;
                                      });
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          _buildTextField(
                            controller: _teleponController,
                            label: 'No. Telepon',
                            hint: 'Nomor yang dapat dihubungi',
                            icon: Icons.phone_outlined,
                            keyboardType: TextInputType.phone,
                          ),
                          const SizedBox(height: 12),
                          _buildTextField(
                            controller: _catatanController,
                            label: 'Catatan Khusus (Opsional)',
                            hint: 'Alergi obat, riwayat penyakit, dll.',
                            icon: Icons.note_alt_outlined,
                            maxLines: 3,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ========== DETAIL KAMAR ==========
                    _buildSectionTitle('Detail Kamar'),
                    const SizedBox(height: 8),
                    _buildCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Kelas Kamar',
                            style: TextStyle(
                              color: kTextDark,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              'Kelas 1',
                              'Kelas 2',
                              'Kelas 3',
                              'VIP',
                              'VVIP',
                            ].map((kelas) {
                              final isSelected = _kelasKamar == kelas;
                              return ChoiceChip(
                                label: Text(kelas),
                                selected: isSelected,
                                labelStyle: TextStyle(
                                  color:
                                      isSelected ? Colors.white : kTextDark,
                                ),
                                selectedColor: kPrimaryColor,
                                backgroundColor: kBackgroundSoft,
                                onSelected: (_) {
                                  setState(() {
                                    _kelasKamar = kelas;
                                  });
                                },
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Tipe Kasur',
                            style: TextStyle(
                              color: kTextDark,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              _buildSegmentedButton(
                                label: 'Single Bed',
                                isActive: _tipeKasur == 'Single Bed',
                                onTap: () {
                                  setState(() {
                                    _tipeKasur = 'Single Bed';
                                  });
                                },
                              ),
                              const SizedBox(width: 8),
                              _buildSegmentedButton(
                                label: 'Double Bed',
                                isActive: _tipeKasur == 'Double Bed',
                                onTap: () {
                                  setState(() {
                                    _tipeKasur = 'Double Bed';
                                  });
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          _buildDropdownField(
                            label: 'Lantai',
                            icon: Icons.apartment_outlined,
                            value: _lantai,
                            items: const [
                              'Lantai 1',
                              'Lantai 2',
                              'Lantai 3',
                              'Lantai 4',
                              'Lantai 5',
                            ],
                            onChanged: (value) {
                              if (value != null) {
                                setState(() {
                                  _lantai = value;
                                });
                              }
                            },
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Lama Menginap (perkiraan)',
                            style: TextStyle(
                              color: kTextDark,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Text(
                                '$_lamaMenginap Hari',
                                style: const TextStyle(
                                  color: kPrimaryDark,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Slider(
                                  value: _lamaMenginap.toDouble(),
                                  min: 1,
                                  max: 14,
                                  divisions: 13,
                                  activeColor: kPrimaryColor,
                                  label: '$_lamaMenginap Hari',
                                  onChanged: (value) {
                                    setState(() {
                                      _lamaMenginap = value.round();
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ========== JADWAL CHECK-IN ==========
                    _buildSectionTitle('Jadwal Check-In'),
                    const SizedBox(height: 8),
                    _buildCard(
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: _buildDateTimeField(
                                  label: 'Tanggal Check-In',
                                  value: _tanggalCheckIn == null
                                      ? 'Pilih tanggal'
                                      : _getCheckInText().split(' • ').first,
                                  icon: Icons.calendar_today_outlined,
                                  onTap: _pilihTanggal,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildDateTimeField(
                                  label: 'Jam Check-In',
                                  value: _jamCheckIn == null
                                      ? 'Pilih jam'
                                      : _getCheckInText().split(' • ').last,
                                  icon: Icons.access_time,
                                  onTap: _pilihJam,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ========== LAYANAN TAMBAHAN ==========
                    _buildSectionTitle('Layanan Tambahan'),
                    const SizedBox(height: 8),
                    _buildCard(
                      child: Column(
                        children: [
                          _buildAddOnTile(
                            title: 'Sarapan untuk Pasien',
                            subtitle:
                                'Menambah paket sarapan setiap pagi selama menginap.',
                            value: _includeSarapan,
                            price: 'Rp 50.000 / malam',
                            onChanged: (val) {
                              setState(() {
                                _includeSarapan = val ?? false;
                              });
                            },
                          ),
                          Divider(height: 16),
                          _buildAddOnTile(
                            title: 'Tempat Tidur Pendamping',
                            subtitle:
                                'Kasur tambahan untuk pendamping di dalam kamar.',
                            value: _includePendamping,
                            price: 'Rp 150.000 / malam',
                            onChanged: (val) {
                              setState(() {
                                _includePendamping = val ?? false;
                              });
                            },
                          ),
                          Divider(height: 16),
                          _buildAddOnTile(
                            title: 'Asuransi Tambahan',
                            subtitle:
                                'Proteksi tambahan untuk kondisi darurat tertentu.',
                            value: _includeAsuransi,
                            price: 'Rp 100.000 sekali bayar',
                            onChanged: (val) {
                              setState(() {
                                _includeAsuransi = val ?? false;
                              });
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 100), // space for bottom bar
                  ],
                ),
              ),
            ),

            // ========== BOTTOM SUMMARY ==========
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
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Perkiraan Biaya',
                            style: TextStyle(
                              color: kTextDark,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _formatRupiah(total),
                            style: const TextStyle(
                              color: kPrimaryDark,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Tarif final dan ketersediaan kamar akan dikonfirmasi admin.',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 170,
                      height: 48,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(999),
                          gradient: const LinearGradient(
                            colors: [kPrimaryColor, kPrimaryDark],
                          ),
                        ),
                        child: ElevatedButton(
                          onPressed: _kirimPermintaanBooking,
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                          child: const Text(
                            'Kirim Permintaan',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                    ),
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

  Widget _buildHeaderInfo() {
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
                  'RS Emora Sehat',
                  style: TextStyle(
                    color: kTextDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Layanan kamar rawat inap dengan fasilitas lengkap dan nyaman.',
                  style: const TextStyle(
                    color: kGrey600,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: kGrey600,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        'Jl. Kesehatan No. 21, Kota Emora',
                        style: const TextStyle(
                          color: kGrey600,
                          fontSize: 11,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildStepIndicator() {
    return Row(
      children: [
        _buildStepItem('1', 'Data Pasien', true),
        _buildStepDivider(),
        _buildStepItem('2', 'Detail Kamar', true),
        _buildStepDivider(),
        _buildStepItem('3', 'Jadwal & Biaya', true),
      ],
    );
  }

  Widget _buildStepItem(String number, String label, bool isActive) {
    return Expanded(
      child: Column(
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor:
                isActive ? kPrimaryColor : kGrey300,
            child: Text(
              number,
              style: TextStyle(
                color: isActive ? Colors.white : kTextDark,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isActive ? kPrimaryDark : kGrey500,
              fontSize: 11,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepDivider() {
    return SizedBox(
      width: 28,
      child: Divider(
        color: kGrey300,
        thickness: 2,
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: kTextDark,
        fontWeight: FontWeight.w700,
        fontSize: 16,
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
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

  Widget _buildTextField({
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
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: kGrey300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: kPrimaryColor, width: 1.4),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required IconData icon,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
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
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: kBackgroundSoft,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: kGrey300),
          ),
          child: DropdownButtonFormField<String>(
            value: value,
            icon: const Icon(Icons.keyboard_arrow_down_rounded),
            decoration: InputDecoration(
              border: InputBorder.none,
              prefixIcon: Icon(icon, color: kPrimaryColor),
            ),
            items: items
                .map(
                  (e) => DropdownMenuItem(
                    value: e,
                    child: Text(e),
                  ),
                )
                .toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildSegmentedButton({
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? kPrimaryColor : kBackgroundSoft,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: isActive ? kPrimaryColor : kGrey300,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isActive ? Colors.white : kTextDark,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDateTimeField({
    required String label,
    required String value,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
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
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: kBackgroundSoft,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              children: [
                Icon(icon, color: kPrimaryColor, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    value,
                    style: TextStyle(
                      color: value == 'Pilih tanggal' || value == 'Pilih jam'
                          ? kGrey500
                          : kTextDark,
                      fontSize: 13,
                    ),
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: kTextDark,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddOnTile({
    required String title,
    required String subtitle,
    required String price,
    required bool value,
    required ValueChanged<bool?> onChanged,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: value,
          activeColor: kPrimaryColor,
          onChanged: onChanged,
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: kTextDark,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                price,
                style: const TextStyle(
                  color: kPrimaryDark,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRowDialog(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade700,
                fontSize: 13,
                fontWeight: isBold ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
          const SizedBox(width: 6),
          const Text(':'),
          const SizedBox(width: 6),
          Expanded(
            flex: 6,
            child: Text(
              value.isEmpty ? '-' : value,
              style: TextStyle(
                color: kTextDark,
                fontSize: 13,
                fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}