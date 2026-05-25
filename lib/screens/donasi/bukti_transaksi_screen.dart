import 'package:flutter/material.dart';
import 'detail_donasi_terkumpul_screen.dart';

class BuktiTransaksiScreen extends StatelessWidget {
  final String title;
  final String nominal;
  final String metode;
  final String tanggal;

  const BuktiTransaksiScreen({
    super.key,
    required this.title,
    required this.nominal,
    required this.metode,
    required this.tanggal,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDCE5EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF154A78),
        centerTitle: true,
        title: const Text(
          'Bukti Transaksi',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(22, 20, 22, 18),
        child: Column(
          children: [
            Image.asset('assets/images/mascot.png', width: 145),

            const SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text(
                    'Transaksi Berhasil',
                    style: TextStyle(
                      color: Color(0xFF154A78),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 24),

                  transactionRow('ID Donasi', 'DNS-2025-0211-0021'),
                  transactionRow('Tanggal', tanggal),
                  transactionRow('Sumber Dana', 'Susi Susanti'),

                  const SizedBox(height: 8),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Detail Pembayaran',
                      style: TextStyle(
                        color: Color(0xFF154A78),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  transactionRow('Nominal', nominal),
                  transactionRow('Total', nominal),
                  transactionRow('Metode pembayaran', metode),
                ],
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD92F2F),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DetailDonasiTerkumpulScreen(),
                    ),
                  );
                },
                child: const Text(
                  'Lihat Detail Donasi',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget transactionRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: Color(0xFF154A78), fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: Color(0xFF154A78),
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
