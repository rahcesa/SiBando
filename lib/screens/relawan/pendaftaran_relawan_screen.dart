import 'package:flutter/material.dart';
import 'status_relawan_screen.dart';

class PendaftaranRelawanScreen extends StatefulWidget {
  const PendaftaranRelawanScreen({super.key});

  @override
  State<PendaftaranRelawanScreen> createState() =>
      _PendaftaranRelawanScreenState();
}

class _PendaftaranRelawanScreenState extends State<PendaftaranRelawanScreen> {
  bool genderLaki = true;
  bool genderPerempuan = false;

  bool medis = true;
  bool logistik = false;
  bool evakuasi = true;

  bool agreement = false;

  final namaController = TextEditingController();
  final hpController = TextEditingController();
  final domisiliController = TextEditingController();
  final usiaController = TextEditingController();
  final pengalamanController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: const Color(0xFF154A78),
        centerTitle: true,
        title: const Text(
          'Pendaftaran Relawan',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Isi data berikut untuk mendaftar',
              style: TextStyle(color: Color(0xFF154A78), fontSize: 14),
            ),

            const SizedBox(height: 10),

            sectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sectionTitle('Informasi Diri'),

                  label('Nama *'),
                  inputField(namaController, 'Masukkan nama lengkap'),

                  label('Nomor Handphone Aktif *'),
                  inputField(hpController, '08xxxxxxxxxx'),

                  label('Domisili *'),
                  inputField(
                    domisiliController,
                    'Masukkan kota atau kecamatan',
                  ),

                  label('Usia *'),
                  inputField(usiaController, ''),

                  const SizedBox(height: 10),

                  label('Jenis Kelamin *'),

                  Row(
                    children: [
                      smallCheckbox(
                        value: genderLaki,
                        text: 'Laki-laki',
                        onChanged: (value) {
                          setState(() {
                            genderLaki = true;
                            genderPerempuan = false;
                          });
                        },
                      ),

                      const SizedBox(width: 10),

                      smallCheckbox(
                        value: genderPerempuan,
                        text: 'Perempuan',
                        onChanged: (value) {
                          setState(() {
                            genderPerempuan = true;
                            genderLaki = false;
                          });
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            sectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sectionTitle('Kualifikasi Relawan'),

                  const Text(
                    'Pilih Peran :',
                    style: TextStyle(color: Color(0xFF154A78), fontSize: 12),
                  ),

                  smallCheckbox(
                    value: medis,
                    text: 'Medis',
                    onChanged: (value) {
                      setState(() => medis = value!);
                    },
                  ),
                  smallCheckbox(
                    value: logistik,
                    text: 'Logistik',
                    onChanged: (value) {
                      setState(() => logistik = value!);
                    },
                  ),
                  smallCheckbox(
                    value: evakuasi,
                    text: 'Evakuasi',
                    onChanged: (value) {
                      setState(() => evakuasi = value!);
                    },
                  ),

                  const SizedBox(height: 6),

                  label('Pengalaman'),

                  TextField(
                    controller: pengalamanController,
                    maxLines: 3,
                    decoration: inputDecoration(
                      'Sebutkan pengalaman anda yang relevan',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE0E0E0)),
              ),
              child: Row(
                children: [
                  Checkbox(
                    value: agreement,
                    activeColor: const Color(0xFF154A78),
                    onChanged: (value) {
                      setState(() => agreement = value!);
                    },
                  ),
                  const Expanded(
                    child: Text(
                      'Saya siap ditugaskan dan mengikuti arahan di lapangan, serta menjalankan tugas dalam keadaan sehat jasmani.',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 13,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 34),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD92F2F),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
                onPressed: agreement
                    ? () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const StatusRelawanScreen(),
                          ),
                        );
                      }
                    : null,
                child: const Text(
                  'Kirim Pendaftaran',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget sectionCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE0E0E0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget label(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 4),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 13,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget inputField(TextEditingController controller, String hint) {
    return TextField(controller: controller, decoration: inputDecoration(hint));
  }

  InputDecoration inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.grey, fontSize: 11),
      filled: true,
      fillColor: const Color(0xFFF0F2F5),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      isDense: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide.none,
      ),
    );
  }

  Widget smallCheckbox({
    required bool value,
    required String text,
    required Function(bool?) onChanged,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 34,
          height: 34,
          child: Checkbox(
            value: value,
            activeColor: const Color(0xFF154A78),
            onChanged: onChanged,
          ),
        ),
        Text(text, style: const TextStyle(color: Colors.black, fontSize: 13)),
        const SizedBox(width: 8),
      ],
    );
  }
}
