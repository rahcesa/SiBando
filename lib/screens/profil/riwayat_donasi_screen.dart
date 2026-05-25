import 'package:flutter/material.dart';
import '../donasi/bukti_transaksi_screen.dart';

class RiwayatDonasiScreen extends StatelessWidget {
  const RiwayatDonasiScreen({super.key});

  final List<Map<String, String>> data = const [
    {
      'icon': 'assets/images/icon_banjir.png',
      'title': 'Banjir Sumatera',
      'date': '25 November 2025',
      'amount': 'Rp 2.000.000',
      'method': 'DANA',
    },
    {
      'icon': 'assets/images/icon_gunung.png',
      'title': 'Erupsi Gunung Merapi',
      'date': '17 November 2019',
      'amount': 'Rp 100.000',
      'method': 'QRIS',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDCE5EF),

      appBar: AppBar(
        backgroundColor: const Color(0xFF154A78),
        centerTitle: true,
        title: const Text(
          'Riwayat Donasi',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: data.length,
        itemBuilder: (context, index) {
          final item = data[index];

          return donationHistoryCard(
            context,
            icon: item['icon']!,
            title: item['title']!,
            date: item['date']!,
            amount: item['amount']!,
            method: item['method']!,
          );
        },
      ),
    );
  }

  Widget donationHistoryCard(
    BuildContext context, {
    required String icon,
    required String title,
    required String date,
    required String amount,
    required String method,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),

      child: Row(
        children: [
          Image.asset(icon, width: 42, height: 42),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.black87, fontSize: 16),
                ),
                Text(
                  date,
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),

              const Text(
                'Berhasil',
                style: TextStyle(
                  color: Color(0xFF0B7A20),
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 8),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BuktiTransaksiScreen(
                        title: title,
                        nominal: amount,
                        metode: method,
                        tanggal: date,
                      ),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF35ABC4),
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
