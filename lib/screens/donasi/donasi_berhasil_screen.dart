import 'dart:async';
import 'package:flutter/material.dart';
import 'bukti_transaksi_screen.dart';

class DonasiBerhasilScreen extends StatefulWidget {
  final String title;
  final String nominal;
  final String metode;
  final String tanggal;

  const DonasiBerhasilScreen({
    super.key,
    required this.title,
    required this.nominal,
    required this.metode,
    required this.tanggal,
  });

  @override
  State<DonasiBerhasilScreen> createState() => _DonasiBerhasilScreenState();
}

class _DonasiBerhasilScreenState extends State<DonasiBerhasilScreen> {
  Timer? timer;

  @override
  void initState() {
    super.initState();

    timer = Timer(const Duration(seconds: 2), () {
      goToBuktiTransaksi();
    });
  }

  void goToBuktiTransaksi() {
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => BuktiTransaksiScreen(
          title: widget.title,
          nominal: widget.nominal,
          metode: widget.metode,
          tanggal: widget.tanggal,
        ),
      ),
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: goToBuktiTransaksi,
      child: Scaffold(
        backgroundColor: const Color(0xFFDCE5EF),
        appBar: AppBar(
          backgroundColor: const Color(0xFF154A78),
          centerTitle: true,
          automaticallyImplyLeading: false,
          title: const Text(
            'Donasi Berhasil',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/mascot.png', width: 250),
                const SizedBox(height: 36),
                const Text(
                  'Yey! Donasi Sukses',
                  style: TextStyle(
                    color: Color(0xFF154A78),
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Terima kasih atas donasi Anda.\n'
                  'Bantuan Anda akan sangat berarti bagi\n'
                  'mereka yang membutuhkan.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF154A78),
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
