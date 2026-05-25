import 'package:flutter/material.dart';

class AktivitasRelawanScreen extends StatelessWidget {
  const AktivitasRelawanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: const Color(0xFF154A78),
        centerTitle: true,
        title: const Text(
          'Aktivitas',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          activityCard(
            icon: 'assets/images/icon_banjir.png',
            title: 'Banjir Lamongan',
            date: '16 Maret 2025',
            location: 'Lamongan, Jawa Timur',
            role: 'Distribusi logistik',
          ),
          activityCard(
            icon: 'assets/images/icon_kebakaran.png',
            title: 'Kebakaran Surabaya',
            date: '12 Februari 2025',
            location: 'Surabaya, Jawa Timur',
            role: 'Tim medis',
          ),
          activityCard(
            icon: 'assets/images/icon_gunung.png',
            title: 'Erupsi Gunung Merapi',
            date: '17 November 2019',
            location: 'Magelang, Jawa Timur',
            role: 'Tim medis',
          ),
        ],
      ),
    );
  }

  Widget activityCard({
    required String icon,
    required String title,
    required String date,
    required String location,
    required String role,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFCAD8E8),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.14),
            blurRadius: 4,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Row(
        children: [
          Image.asset(icon, width: 62, height: 62),

          const SizedBox(width: 22),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 18),

                infoRow(Icons.calendar_month, date),
                infoRow(Icons.location_on, location),
                infoRow(Icons.local_shipping, role),

                const SizedBox(height: 14),

                Center(
                  child: Container(
                    width: 120,
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE5FFF4),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'Selesai',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF0B7A20),
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        children: [
          Icon(
            icon,
            color: icon == Icons.location_on
                ? const Color(0xFFD92F2F)
                : Colors.black,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}
