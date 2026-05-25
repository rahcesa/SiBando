import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'panduan_bencana_screen.dart';
import 'daftar_bencana_screen.dart';
import 'detail_bencana_screen.dart';
import 'notifikasi_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Color getStatusColor(String status) {
    if (status.contains('Darurat')) {
      return const Color(0xFFD92F2F);
    }

    if (status.contains('Dalam penanganan')) {
      return const Color(0xFFFF7A00);
    }

    if (status.contains('Selesai')) {
      return const Color(0xFF198754);
    }

    return const Color(0xFF154A78);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF154A78),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/logoapi.png',
                    width: 24,
                    height: 24,
                  ),
                  const SizedBox(width: 6),
                  Image.asset('assets/images/teks sibando.png', width: 82),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const NotifikasiScreen(),
                        ),
                      );
                    },
                    child: const Icon(Icons.notifications, color: Colors.white),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Informasi bencana',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Text(
                    'Peta bencana real-time',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PanduanBencanaScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'Panduan bencana ›',
                      style: TextStyle(
                        color: Color(0xFF43B8D5),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: DisasterMap(
                onMarkerTap:
                    ({
                      required String image,
                      required String title,
                      required String location,
                      required String time,
                      required String status,
                      required String iconImage,
                    }) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailBencanaScreen(
                            image: image,
                            title: title,
                            location: location,
                            time: time,
                            status: status,
                            iconImage: iconImage,
                          ),
                        ),
                      );
                    },
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(22),
                    topRight: Radius.circular(22),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Text(
                          'Bencana terkini',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF154A78),
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const DaftarBencanaScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            'Lihat semua >',
                            style: TextStyle(
                              color: Color(0xFF154A78),
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            disasterCard(
                              image: 'assets/images/fotobanjir.png',
                              title: 'Banjir',
                              status: 'Darurat',
                              location:
                                  'Tangerang, 11 April 2026 pukul 06.30 WIB',
                              iconImage: 'assets/images/icon_banjir.png',
                              onDetailTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const DetailBencanaScreen(
                                          image: 'assets/images/fotobanjir.png',
                                          title: 'Banjir',
                                          location: 'Tangerang',
                                          time: '11 April 2026 pukul 06.30 WIB',
                                          status: 'Status : Darurat',
                                          iconImage:
                                              'assets/images/icon_banjir.png',
                                        ),
                                  ),
                                );
                              },
                            ),

                            disasterCard(
                              image: 'assets/images/fotolongsor.png',
                              title: 'Tanah Longsor',
                              status: 'Darurat',
                              location:
                                  'Sumedang, 11 April 2026 pukul 05.10 WIB',
                              iconImage: 'assets/images/icon_longsor.png',
                              onDetailTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const DetailBencanaScreen(
                                          image:
                                              'assets/images/fotolongsor.png',
                                          title: 'Tanah Longsor',
                                          location: 'Sumedang',
                                          time: '11 April 2026 pukul 05.10 WIB',
                                          status: 'Status : Darurat',
                                          iconImage:
                                              'assets/images/icon_longsor.png',
                                        ),
                                  ),
                                );
                              },
                            ),

                            disasterCard(
                              image: 'assets/images/fotogempa.png',
                              title: 'Gempa bumi',
                              status: 'Dalam penanganan',
                              location: 'Maluku, 10 April 2026 pukul 22.15 WIT',
                              iconImage: 'assets/images/icon_gempa.png',
                              onDetailTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const DetailBencanaScreen(
                                          image: 'assets/images/fotogempa.png',
                                          title: 'Gempa bumi',
                                          location: 'Maluku',
                                          time: '10 April 2026 pukul 22.15 WIT',
                                          status: 'Status : Dalam penanganan',
                                          iconImage:
                                              'assets/images/icon_gempa.png',
                                        ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget disasterCard({
    required String image,
    required String title,
    required String status,
    required String location,
    required String iconImage,
    required VoidCallback onDetailTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFDDE5EF),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(image, width: 76, height: 76, fit: BoxFit.cover),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF154A78),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  status,
                  style: TextStyle(
                    color: getStatusColor(status),
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  location,
                  style: const TextStyle(
                    color: Color(0xFF154A78),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),

          Column(
            children: [
              Image.asset(iconImage, width: 42, height: 42),

              const SizedBox(height: 12),

              GestureDetector(
                onTap: onDetailTap,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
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

class DisasterMap extends StatelessWidget {
  final Function({
    required String image,
    required String title,
    required String location,
    required String time,
    required String status,
    required String iconImage,
  })
  onMarkerTap;

  const DisasterMap({super.key, required this.onMarkerTap});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        height: 160,
        width: double.infinity,
        child: FlutterMap(
          options: const MapOptions(
            initialCenter: LatLng(-7.2, 109.0),
            initialZoom: 5.2,
            minZoom: 4,
            maxZoom: 12,
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.sibando.app',
            ),

            MarkerLayer(
              markers: [
                disasterMarker(
                  point: const LatLng(0.5897, 101.3431),
                  icon: 'assets/images/icon_banjir.png',
                  onTap: () {
                    onMarkerTap(
                      image: 'assets/images/fotobanjir.png',
                      title: 'Banjir',
                      location: 'Sumatera',
                      time: '11 April 2026 pukul 06.30 WIB',
                      status: 'Status : Darurat',
                      iconImage: 'assets/images/icon_banjir.png',
                    );
                  },
                ),

                disasterMarker(
                  point: const LatLng(-6.1783, 106.6319),
                  icon: 'assets/images/icon_banjir.png',
                  onTap: () {
                    onMarkerTap(
                      image: 'assets/images/fotobanjir.png',
                      title: 'Banjir',
                      location: 'Tangerang',
                      time: '11 April 2026 pukul 06.30 WIB',
                      status: 'Status : Darurat',
                      iconImage: 'assets/images/icon_banjir.png',
                    );
                  },
                ),

                disasterMarker(
                  point: const LatLng(-6.8586, 107.9169),
                  icon: 'assets/images/icon_longsor.png',
                  onTap: () {
                    onMarkerTap(
                      image: 'assets/images/fotolongsor.png',
                      title: 'Tanah Longsor',
                      location: 'Sumedang',
                      time: '11 April 2026 pukul 05.10 WIB',
                      status: 'Status : Darurat',
                      iconImage: 'assets/images/icon_longsor.png',
                    );
                  },
                ),

                disasterMarker(
                  point: const LatLng(-0.2787, 111.4753),
                  icon: 'assets/images/icon_kebakaran.png',
                  onTap: () {
                    onMarkerTap(
                      image: 'assets/images/fotokebakaran.png',
                      title: 'Kebakaran',
                      location: 'Kalimantan',
                      time: '10 April 2026 pukul 18.20 WIB',
                      status: 'Status : Dalam penanganan',
                      iconImage: 'assets/images/icon_kebakaran.png',
                    );
                  },
                ),

                disasterMarker(
                  point: const LatLng(-2.5489, 118.0149),
                  icon: 'assets/images/icon_longsor.png',
                  onTap: () {
                    onMarkerTap(
                      image: 'assets/images/fotolongsor.png',
                      title: 'Tanah Longsor',
                      location: 'Sulawesi',
                      time: '10 April 2026 pukul 15.00 WITA',
                      status: 'Status : Dalam penanganan',
                      iconImage: 'assets/images/icon_longsor.png',
                    );
                  },
                ),

                disasterMarker(
                  point: const LatLng(-3.2385, 130.1453),
                  icon: 'assets/images/icon_gempa.png',
                  onTap: () {
                    onMarkerTap(
                      image: 'assets/images/fotogempa.png',
                      title: 'Gempa bumi',
                      location: 'Maluku',
                      time: '10 April 2026 pukul 22.15 WIT',
                      status: 'Status : Dalam penanganan',
                      iconImage: 'assets/images/icon_gempa.png',
                    );
                  },
                ),

                disasterMarker(
                  point: const LatLng(-4.2699, 138.0804),
                  icon: 'assets/images/icon_kebakaran.png',
                  onTap: () {
                    onMarkerTap(
                      image: 'assets/images/fotokebakaran.png',
                      title: 'Kebakaran',
                      location: 'Papua',
                      time: '09 April 2026 pukul 12.00 WIT',
                      status: 'Status : Darurat',
                      iconImage: 'assets/images/icon_kebakaran.png',
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Marker disasterMarker({
    required LatLng point,
    required String icon,
    required VoidCallback onTap,
  }) {
    return Marker(
      point: point,
      width: 42,
      height: 42,
      child: GestureDetector(
        onTap: onTap,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Image.asset('assets/images/icon_marker.png', width: 38, height: 38),
            Image.asset(icon, width: 21, height: 21),
          ],
        ),
      ),
    );
  }
}
