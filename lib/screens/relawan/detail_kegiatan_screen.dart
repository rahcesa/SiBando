import 'package:flutter/material.dart';
import 'pendaftaran_relawan_screen.dart';

class DetailKegiatanScreen extends StatelessWidget {
  final String image;
  final String title;
  final String location;
  final String date;
  final String phone;
  final String status;

  const DetailKegiatanScreen({
    super.key,
    required this.image,
    required this.title,
    required this.location,
    required this.date,
    required this.phone,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final bool isFull = status == 'Penuh';

    return Scaffold(
      backgroundColor: const Color(0xFF154A78),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF154A78),
            child: SafeArea(
              bottom: false,
              child: SizedBox(
                height: 58,
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Expanded(
                      child: Text(
                        'Detail Kegiatan',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
            ),
          ),

          Image.asset(
            image,
            width: double.infinity,
            height: 170,
            fit: BoxFit.cover,
          ),

          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 22, 24, 18),
              decoration: const BoxDecoration(color: Colors.white),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Color(0xFF154A78),
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 14),

                    infoRow(
                      Icons.location_on,
                      location,
                      const Color(0xFFD92F2F),
                    ),
                    const SizedBox(height: 9),
                    infoRow(
                      Icons.calendar_month,
                      date,
                      const Color(0xFF154A78),
                    ),
                    const SizedBox(height: 9),
                    infoRow(Icons.phone, phone, const Color(0xFF154A78)),

                    const SizedBox(height: 18),

                    const Divider(color: Color(0xFF154A78), thickness: 0.6),

                    const SizedBox(height: 12),

                    Row(
                      children: [
                        const Text(
                          'Status :',
                          style: TextStyle(
                            color: Color(0xFF154A78),
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: isFull
                                ? Colors.grey
                                : const Color(0xFFD92F2F),
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Text(
                            status,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                            ),
                          ),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.access_time,
                          color: Colors.grey,
                          size: 18,
                        ),
                        const SizedBox(width: 5),
                        const Text(
                          '08:00 - 17:00',
                          style: TextStyle(
                            color: Color(0xFF154A78),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    const Divider(color: Color(0xFF154A78), thickness: 0.6),

                    const SizedBox(height: 16),

                    const Text(
                      'Deskripsi',
                      style: TextStyle(
                        color: Color(0xFF154A78),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Butuh bantuan evakuasi dan distribusi logistik bagi warga terdampak banjir di daerah Jakarta Selatan.',
                      style: TextStyle(
                        color: Color(0xFF154A78),
                        fontSize: 13,
                        height: 1.45,
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Divider(color: Color(0xFF154A78), thickness: 0.6),

                    const SizedBox(height: 16),

                    const Text(
                      'Kebutuhan :',
                      style: TextStyle(
                        color: Color(0xFF154A78),
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    needItem('Medis (2 / 5)'),
                    needItem('Logistik (8 / 10)'),
                    needItem('Evakuasi (2 / 5)'),

                    const SizedBox(height: 16),

                    const Row(
                      children: [
                        Icon(
                          Icons.person_outline,
                          color: Colors.green,
                          size: 22,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Total : 12/20 relawan',
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ],
                    ),

                    const SizedBox(height: 28),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isFull
                              ? Colors.grey
                              : const Color(0xFFD92F2F),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: isFull
                            ? null
                            : () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const PendaftaranRelawanScreen(),
                                  ),
                                );
                              },
                        child: const Text(
                          'Daftar jadi relawan',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget infoRow(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Color(0xFF154A78), fontSize: 13),
          ),
        ),
      ],
    );
  }

  Widget needItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Row(
        children: [
          const Icon(Icons.check_box_outlined, color: Colors.grey, size: 18),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(color: Color(0xFF154A78), fontSize: 13),
          ),
        ],
      ),
    );
  }
}
