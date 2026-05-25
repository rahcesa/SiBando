import 'package:flutter/material.dart';

class DaftarDonaturScreen extends StatelessWidget {
  const DaftarDonaturScreen({super.key});

  final List<Map<String, String>> donors = const [
    {
      'initial': 'S',
      'name': 'S** S******',
      'amount': 'Rp 2.000.000',
      'time': '02 Des 2025 04.18',
    },
    {
      'initial': 'A',
      'name': 'A** A****',
      'amount': 'Rp 5.000.000',
      'time': '02 Des 2025 03.48',
    },
    {
      'initial': 'H',
      'name': 'H******',
      'amount': 'Rp 12.000.000',
      'time': '02 Des 2025 02.35',
    },
    {
      'initial': 'S',
      'name': 'S*****',
      'amount': 'Rp 2.500.000',
      'time': '02 Des 2025 02.13',
    },
    {
      'initial': 'B',
      'name': 'B*** H*******',
      'amount': 'Rp 20.000.000',
      'time': '02 Des 2025 01.28',
    },
    {
      'initial': 'B',
      'name': 'R******',
      'amount': 'Rp 8.900.000',
      'time': '01 Des 2025 06.18',
    },
    {
      'initial': 'D',
      'name': 'D*** A******',
      'amount': 'Rp 800.000',
      'time': '01 Des 2025 05.55',
    },
    {
      'initial': 'A',
      'name': 'A****',
      'amount': 'Rp 150.000',
      'time': '01 Des 2025 05.48',
    },
    {
      'initial': 'G',
      'name': 'G**** T*****',
      'amount': 'Rp 200.000',
      'time': '01 Des 2025 05.30',
    },
    {
      'initial': 'Q',
      'name': 'Q******* N***',
      'amount': 'Rp 3.600.000',
      'time': '01 Des 2025 04.00',
    },
  ];

  Color getColor(int index) {
    final colors = [
      Color(0xFFA927A8),
      Color(0xFF35ABC4),
      Color(0xFFFFA51E),
      Color(0xFF154A78),
      Color(0xFF596578),
      Color(0xFFC51F27),
      Color(0xFF35ABC4),
      Color(0xFFE92768),
      Color(0xFF000000),
      Color(0xFFFFD500),
    ];
    return colors[index % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDCE5EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF154A78),
        centerTitle: true,
        title: const Text(
          'Daftar Donatur',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(18),
        itemCount: donors.length,
        itemBuilder: (context, index) {
          final donor = donors[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            decoration: BoxDecoration(
              color: const Color(0xFFCAD8E8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: getColor(index),
                  child: Text(
                    donor['initial']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Text(
                    donor['name']!,
                    style: const TextStyle(
                      color: Color(0xFF154A78),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      donor['amount']!,
                      style: const TextStyle(
                        color: Color(0xFF154A78),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      donor['time']!,
                      style: const TextStyle(
                        color: Color(0xFF154A78),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
