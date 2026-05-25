import 'package:flutter/material.dart';
import 'detail_kegiatan_screen.dart';
import 'status_relawan_screen.dart';

class RelawanScreen extends StatelessWidget {
  const RelawanScreen({super.key});

  final List<Map<String, String>> data = const [
    {
      'image': 'assets/images/fotobanjir.png',
      'title': 'Banjir',
      'location': 'Tangerang',
      'date': '11 April 2026',
      'phone': '087655488890',
      'status': 'Butuh Relawan',
      'icon': 'assets/images/icon_banjir.png',
    },
    {
      'image': 'assets/images/fotogempa.png',
      'title': 'Gempa bumi',
      'location': 'Maluku',
      'date': '10 April 2026',
      'phone': '087655488890',
      'status': 'Penuh',
      'icon': 'assets/images/icon_gempa.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDCE5EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF154A78),
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          'Kegiatan Relawan',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 90),
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Cari...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.zero,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFB8C4D2)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFF154A78)),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const StatusRelawanScreen(),
                    ),
                  );
                },
                child: const CircleAvatar(
                  radius: 14,
                  backgroundColor: Color(0xFF154A78),
                  child: Icon(Icons.access_time, color: Colors.white, size: 16),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          ...data.map((item) {
            return volunteerCard(context, item);
          }),
        ],
      ),
    );
  }

  Widget volunteerCard(BuildContext context, Map<String, String> item) {
    final bool isFull = item['status'] == 'Penuh';

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFCAD8E8),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(9),
            child: Image.asset(
              item['image']!,
              width: double.infinity,
              height: 110,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['title']!,
                      style: const TextStyle(
                        color: Color(0xFF154A78),
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          color: Color(0xFFD92F2F),
                          size: 17,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          item['location']!,
                          style: const TextStyle(color: Color(0xFF154A78)),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_month,
                          color: Color(0xFF154A78),
                          size: 17,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          item['date']!,
                          style: const TextStyle(color: Color(0xFF154A78)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Image.asset(item['icon']!, width: 42, height: 42),
            ],
          ),

          const SizedBox(height: 12),

          isFull
              ? Container(
                  width: double.infinity,
                  height: 38,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD8D2D0),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Penuh',
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              : Row(
                  children: [
                    const Text(
                      'Status : Butuh Relawan',
                      style: TextStyle(
                        color: Color(0xFF0B7A20),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailKegiatanScreen(
                              image: item['image']!,
                              title: item['title']!,
                              location: item['location']!,
                              date: item['date']!,
                              phone: item['phone']!,
                              status: item['status']!,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFD92F2F),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'Lihat Detail',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}
