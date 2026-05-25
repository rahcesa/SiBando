import 'package:flutter/material.dart';

class PanduanBencanaScreen extends StatelessWidget {
  const PanduanBencanaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: const Color(0xFF154A78),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Panduan bencana',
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

      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 18, 24, 0),
          child: ListView(
            padding: const EdgeInsets.only(bottom: 16),
            children: [
              guideItem(
                image: 'assets/images/icon_longsor.png',
                title: 'Tanah Longsor',
                description:
                    'Pergerakan massa tanah atau batuan dari lereng yang dapat menyebabkan kerusakan dan membahayakan masyarakat di sekitarnya.',
              ),

              guideItem(
                image: 'assets/images/icon_banjir.png',
                title: 'Banjir',
                description:
                    'Kondisi meluapnya air yang menggenangi daratan akibat curah hujan tinggi atau meluapnya sungai.',
              ),

              guideItem(
                image: 'assets/images/icon_kebakaran.png',
                title: 'Kebakaran',
                description:
                    'Peristiwa terjadinya api yang tidak terkendali yang dapat merusak lingkungan, hutan, maupun permukiman.',
              ),

              guideItem(
                image: 'assets/images/icon_gempa.png',
                title: 'Gempa bumi',
                description:
                    'Getaran pada permukaan bumi akibat pergerakan lempeng tektonik yang berpotensi menimbulkan kerusakan.',
              ),

              guideItem(
                image: 'assets/images/icon_gunung.png',
                title: 'Gunung meletus',
                description:
                    'Aktivitas vulkanik berupa keluarnya lava, abu, dan gas dari dalam bumi yang dapat berdampak luas.',
              ),

              guideItem(
                image: 'assets/images/icon_angin.png',
                title: 'Angin kencang',
                description:
                    'Pergerakan udara dengan kecepatan tinggi yang dapat merusak bangunan dan lingkungan sekitar.',
              ),

              guideItem(
                image: 'assets/images/icon_tsunami.png',
                title: 'Tsunami',
                description:
                    'Gelombang laut besar yang disebabkan oleh gempa bawah laut dan dapat menerjang wilayah pesisir.',
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 10),
          child: bottomInfoCard(),
        ),
      ),
    );
  }

  Widget guideItem({
    required String image,
    required String title,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(image, width: 46, height: 46),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF154A78),
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  description,
                  style: const TextStyle(
                    color: Color(0xFF154A78),
                    fontSize: 11,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget bottomInfoCard() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 24),
          padding: const EdgeInsets.fromLTRB(14, 12, 110, 14),
          decoration: BoxDecoration(
            color: const Color(0xFFDDE5EF),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hai! Ini adalah panduan jenis bencana',
                style: TextStyle(
                  color: Color(0xFF154A78),
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Gunakan warna dan ikon untuk mengenali setiap bencana dengan mudah',
                style: TextStyle(
                  color: Color(0xFF154A78),
                  fontSize: 11,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),

        Positioned(
          right: 0,
          bottom: 0,
          child: Image.asset('assets/images/mascot.png', width: 120),
        ),
      ],
    );
  }
}
