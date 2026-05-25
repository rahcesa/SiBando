import 'package:flutter/material.dart';
import 'detail_bencana_screen.dart';

class NotifikasiScreen extends StatelessWidget {
  const NotifikasiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF154A78),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Notifikasi',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Hari ini',
            style: TextStyle(
              color: Color(0xFF154A78),
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          notificationCard(
            context: context,
            iconImage: 'assets/images/icon_banjir.png',
            image: 'assets/images/fotobanjir.png',
            title:
                'Banjir terjadi di wilayah Tangerang Selatan akibat curah hujan tinggi',
            location: 'Tangerang',
            time: '11 April 2026 pukul 06.30 WIB',
            disasterTitle: 'Banjir',
            status: 'Status : Darurat',
          ),

          notificationCard(
            context: context,
            iconImage: 'assets/images/icon_longsor.png',
            image: 'assets/images/fotolongsor.png',
            title:
                'Tanah longsor terjadi di Sumedang yang menyebabkan akses jalan tertutup',
            location: 'Sumedang',
            time: '11 April 2026 pukul 05.10 WIB',
            disasterTitle: 'Tanah longsor',
            status: 'Status : Darurat',
          ),

          const SizedBox(height: 8),

          const Text(
            'Kemarin',
            style: TextStyle(
              color: Color(0xFF154A78),
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          notificationCard(
            context: context,
            iconImage: 'assets/images/icon_gempa.png',
            image: 'assets/images/fotogempa.png',
            title: 'Gempa bumi mengguncang wilayah Maluku dengan magnitudo 5,9',
            location: 'Maluku',
            time: '10 April 2026 pukul 22.15 WIT',
            disasterTitle: 'Gempa bumi',
            status: 'Status : Dalam penanganan',
          ),

          notificationCard(
            context: context,
            iconImage: 'assets/images/icon_angin.png',
            image: 'assets/images/fotoangin.png',
            title:
                'Angin kencang melanda wilayah Yogyakarta dan merusak beberapa bangunan',
            location: 'Yogyakarta',
            time: '10 April 2026 pukul 18.20 WIB',
            disasterTitle: 'Angin kencang',
            status: 'Status : Dalam penanganan',
          ),

          notificationCard(
            context: context,
            iconImage: 'assets/images/icon_gunung.png',
            image: 'assets/images/fotogunung.png',
            title:
                'Aktivitas Gunung Merapi meningkat dan berpotensi terjadi erupsi',
            location: 'Sleman',
            time: '10 April 2026 pukul 16.00 WIB',
            disasterTitle: 'Gunung meletus',
            status: 'Status : Darurat',
          ),
        ],
      ),
    );
  }

  Widget notificationCard({
    required BuildContext context,
    required String iconImage,
    required String image,
    required String title,
    required String location,
    required String time,
    required String disasterTitle,
    required String status,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFDDE5EF),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Row(
        children: [
          Image.asset(iconImage, width: 58, height: 58),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF154A78),
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    height: 1.3,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  '$location, $time',
                  style: const TextStyle(
                    color: Color(0xFF154A78),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailBencanaScreen(
                    image: image,
                    title: disasterTitle,
                    location: location,
                    time: time,
                    status: status,
                    iconImage: iconImage,
                  ),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF43B8D5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Lihat detail',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
