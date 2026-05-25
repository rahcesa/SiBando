import 'package:flutter/material.dart';
import 'detail_bencana_screen.dart';

class DaftarBencanaScreen extends StatefulWidget {
  const DaftarBencanaScreen({super.key});

  @override
  State<DaftarBencanaScreen> createState() => _DaftarBencanaScreenState();
}

class _DaftarBencanaScreenState extends State<DaftarBencanaScreen> {
  String selectedCategory = 'Tanah longsor';

  final List<String> categories = [
    'Tanah longsor',
    'Banjir',
    'Kebakaran',
    'Gempa bumi',
    'Gunung meletus',
    'Angin kencang',
    'Tsunami',
  ];

  List<Map<String, String>> get filteredData {
    return disasterData
        .where((item) => item['category'] == selectedCategory)
        .toList();
  }

  final List<Map<String, String>> disasterData = [
    {
      'category': 'Tanah longsor',
      'image': 'assets/images/fotolongsor.png',
      'title': 'Tanah longsor',
      'location': 'Sumedang',
      'time': '09 april 2026 pukul 17.30 WIB',
      'status': 'Status : Darurat',
      'icon': 'assets/images/icon_longsor.png',
    },
    {
      'category': 'Tanah longsor',
      'image': 'assets/images/fotolongsor.png',
      'title': 'Tanah longsor',
      'location': 'Deli Serdang',
      'time': '09 April 2026 pukul 14.34 WIB',
      'status': 'Status : Darurat',
      'icon': 'assets/images/icon_longsor.png',
    },
    {
      'category': 'Banjir',
      'image': 'assets/images/fotobanjir.png',
      'title': 'Banjir',
      'location': 'Tangerang',
      'time': '05 April 2026 pukul 23.43 WIB',
      'status': 'Status : Dalam penanganan',
      'icon': 'assets/images/icon_banjir.png',
    },
    {
      'category': 'Banjir',
      'image': 'assets/images/fotobanjir.png',
      'title': 'Banjir',
      'location': 'Barito selatan',
      'time': '01 Januari 2026 pukul 08.00 WIB',
      'status': 'Status : Selesai',
      'icon': 'assets/images/icon_banjir.png',
    },
    {
      'category': 'Gempa bumi',
      'image': 'assets/images/fotogempa.png',
      'title': 'Gempa bumi',
      'location': 'Sumatera',
      'time': '25 November 2025 pukul 10.00 WIB',
      'status': 'Status : Selesai',
      'icon': 'assets/images/icon_gempa.png',
    },
    {
      'category': 'Kebakaran',
      'image': 'assets/images/fotokebakaran.png',
      'title': 'Kebakaran',
      'location': 'Riau',
      'time': '20 Agustus 2025 pukul 12.00 WIB',
      'status': 'Status : Selesai',
      'icon': 'assets/images/icon_kebakaran.png',
    },
  ];

  Color getStatusColor(String status) {
    if (status.contains('Darurat')) return const Color(0xFFD92F2F);
    if (status.contains('penanganan')) return Colors.orange;
    return Colors.green;
  }

  String getCategoryIcon(String category) {
    switch (category) {
      case 'Tanah longsor':
        return 'assets/images/icon_longsor.png';
      case 'Banjir':
        return 'assets/images/icon_banjir.png';
      case 'Kebakaran':
        return 'assets/images/icon_kebakaran.png';
      case 'Gempa bumi':
        return 'assets/images/icon_gempa.png';
      case 'Gunung meletus':
        return 'assets/images/icon_gunung.png';
      case 'Angin kencang':
        return 'assets/images/icon_angin.png';
      case 'Tsunami':
        return 'assets/images/icon_tsunami.png';
      default:
        return 'assets/images/icon_banjir.png';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDCE5EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF154A78),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Daftar bencana',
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
      body: Column(
        children: [
          Container(
            height: 34,
            color: Colors.white,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = category == selectedCategory;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedCategory = category;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 14),
                    child: Row(
                      children: [
                        Image.asset(
                          getCategoryIcon(category),
                          width: 12,
                          height: 12,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          category,
                          style: TextStyle(
                            color: const Color(0xFF154A78),
                            fontSize: 10,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: filteredData.isEmpty
                ? const Center(
                    child: Text(
                      'Belum ada data bencana',
                      style: TextStyle(
                        color: Color(0xFF154A78),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredData.length,
                    itemBuilder: (context, index) {
                      final item = filteredData[index];

                      return disasterListCard(
                        image: item['image']!,
                        title: item['title']!,
                        location: item['location']!,
                        time: item['time']!,
                        status: item['status']!,
                        statusColor: getStatusColor(item['status']!),
                        iconImage: item['icon']!,

                        onDetailTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailBencanaScreen(
                                image: item['image']!,
                                title: item['title']!,
                                location: item['location']!,
                                time: item['time']!,
                                status: item['status']!,
                                iconImage: item['icon']!,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget disasterListCard({
    required String image,
    required String title,
    required String location,
    required String time,
    required String status,
    required Color statusColor,
    required String iconImage,
    required VoidCallback onDetailTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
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
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(image, width: 76, height: 76, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF154A78),
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Text(
                  location,
                  style: const TextStyle(
                    color: Color(0xFF154A78),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  time,
                  style: const TextStyle(
                    color: Color(0xFF154A78),
                    fontSize: 10,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),

          Column(
            children: [
              Image.asset(iconImage, width: 42, height: 42),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: onDetailTap,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF43B8D5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'Lihat detail',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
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
