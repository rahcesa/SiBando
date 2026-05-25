import 'package:flutter/material.dart';

class StatusRelawanScreen extends StatelessWidget {
  const StatusRelawanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: const Color(0xFF154A78),
        centerTitle: true,
        title: const Text(
          'Status Relawan',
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
          statusCard(
            image: 'assets/images/fotobanjir.png',
            statusText: 'Diterima',
            statusColor: Colors.green,
            message: 'Pendaftaran anda telah disetujui',
            subMessage: 'Penyelenggara akan segera menghubungi anda',
            showImage: true,
          ),

          statusCard(
            image: 'assets/images/fotobanjir.png',
            statusText: 'Pending',
            statusColor: Colors.orange,
            message: 'Menunggu konfirmasi penyelenggara',
            subMessage: '',
            showImage: false,
          ),

          statusCard(
            image: 'assets/images/fotobanjir.png',
            statusText: 'Ditolak',
            statusColor: Colors.red,
            message: 'Kuota relawan telah terpenuhi',
            subMessage: '',
            showImage: false,
          ),
        ],
      ),
    );
  }

  Widget statusCard({
    required String image,
    required String statusText,
    required Color statusColor,
    required String message,
    required String subMessage,
    required bool showImage,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFCAD8E8),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Banjir',
                  style: TextStyle(
                    color: Color(0xFF154A78),
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    CircleAvatar(radius: 4, backgroundColor: statusColor),
                    const SizedBox(width: 6),
                    Text(
                      statusText,
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 4),

          const Row(
            children: [
              Icon(Icons.location_on, color: Color(0xFFD92F2F), size: 15),
              SizedBox(width: 4),
              Text(
                'Tangerang',
                style: TextStyle(color: Color(0xFF154A78), fontSize: 11),
              ),
            ],
          ),

          const SizedBox(height: 4),

          const Row(
            children: [
              Icon(Icons.calendar_month, color: Color(0xFF154A78), size: 15),
              SizedBox(width: 4),
              Text(
                '11 April 2026',
                style: TextStyle(color: Color(0xFF154A78), fontSize: 11),
              ),
            ],
          ),

          const SizedBox(height: 10),

          if (showImage)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                image,
                width: double.infinity,
                height: 105,
                fit: BoxFit.cover,
              ),
            )
          else
            Container(
              width: double.infinity,
              height: 1,
              color: const Color(0xFF154A78),
            ),

          const SizedBox(height: 8),

          Text(
            message,
            style: TextStyle(
              color: statusText == 'Diterima'
                  ? Colors.green
                  : statusText == 'Pending'
                  ? Colors.orange
                  : Colors.red,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),

          if (subMessage.isNotEmpty)
            Text(
              subMessage,
              style: const TextStyle(color: Colors.green, fontSize: 10),
            ),
        ],
      ),
    );
  }
}
