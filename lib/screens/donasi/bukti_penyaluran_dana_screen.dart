import 'package:flutter/material.dart';
import 'daftar_donatur_screen.dart';

class BuktiPenyaluranDanaScreen extends StatelessWidget {
  final String image;
  final String title;
  final String location;
  final String date;

  const BuktiPenyaluranDanaScreen({
    super.key,
    required this.image,
    required this.title,
    required this.location,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF154A78),
      body: Column(
        children: [
          SizedBox(
            height: 285,
            child: Stack(
              children: [
                Image.asset(
                  image,
                  width: double.infinity,
                  height: 285,
                  fit: BoxFit.cover,
                ),
                Container(
                  width: double.infinity,
                  height: 285,
                  color: Colors.black.withOpacity(0.45),
                ),
                SafeArea(
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Expanded(
                        child: Text(
                          'Bukti Penyaluran Dana',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: 22,
                  child: Text(
                    'Penanganan $title\n$location',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(18),
                  topRight: Radius.circular(18),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const Text(
                      'Status : Selesai',
                      style: TextStyle(
                        color: Color(0xFF0B7A20),
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 14),

                    Row(
                      children: [
                        totalBox('Total dana terkumpul', 'Rp 150.000.000'),
                        const SizedBox(width: 10),
                        totalBox('Total dana tersalurkan', 'Rp 150.000.000'),
                      ],
                    ),

                    const SizedBox(height: 18),

                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Ringkasan penyaluran dana',
                        style: TextStyle(
                          color: Color(0xFF154A78),
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    fundRow(
                      Icons.restaurant,
                      'Logistik & Makanan',
                      'Rp 40.000.000',
                      '27%',
                    ),
                    fundRow(
                      Icons.medical_services,
                      'Obat-obatan',
                      'Rp 30.000.000',
                      '20%',
                    ),
                    fundRow(
                      Icons.water_drop,
                      'Air Bersih',
                      'Rp 25.000.000',
                      '17%',
                    ),
                    fundRow(
                      Icons.home,
                      'Tempat Penampungan',
                      'Rp 55.000.000',
                      '36%',
                    ),

                    const SizedBox(height: 12),

                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Tanggal kejadian : 10 Februari 2025\nTanggal Penyaluran : 20 Februari 2025',
                        style: TextStyle(
                          color: Color(0xFF154A78),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          height: 1.6,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Dokumentasi',
                        style: TextStyle(
                          color: Color(0xFF154A78),
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        docImage('assets/images/dokumentasi1.png'),
                        docImage('assets/images/dokumentasi2.png'),
                        docImage('assets/images/dokumentasi3.png'),
                        docImage('assets/images/dokumentasi4.png'),
                      ],
                    ),
                    const SizedBox(height: 10),

                    const Text(
                      'Bantuan telah disalurkan kepada masyarakat terdampak bencana secara bertahap sesuai kebutuhan di lapangan.',
                      style: TextStyle(
                        color: Color(0xFF154A78),
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),

                    const SizedBox(height: 14),

                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            '986 Donatur telah berkontribusi',
                            style: TextStyle(
                              color: Color(0xFF154A78),
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const DaftarDonaturScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            'Lihat detail ›',
                            style: TextStyle(
                              color: Color(0xFF35ABC4),
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget totalBox(String title, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF154A78),
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFD4DEEA),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF154A78),
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget docImage(String image) {
    return Expanded(
      child: Container(
        height: 55,
        margin: const EdgeInsets.only(right: 5),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Image.asset(
            image,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: const Color(0xFFD4DEEA),
                child: const Icon(Icons.image, color: Color(0xFF154A78)),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget fundRow(IconData icon, String name, String amount, String percent) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFD4DEEA),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: [
                  Icon(icon, size: 18, color: Color(0xFF154A78)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      name,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF154A78),
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 7),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFD4DEEA),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                '$amount   $percent',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFF154A78), fontSize: 10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget docBox() {
    return Expanded(
      child: Container(
        height: 55,
        margin: const EdgeInsets.only(right: 5),
        decoration: BoxDecoration(
          color: const Color(0xFFD4DEEA),
          borderRadius: BorderRadius.circular(6),
        ),
        child: const Icon(Icons.image, color: Color(0xFF154A78)),
      ),
    );
  }
}
