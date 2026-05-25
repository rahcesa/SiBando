import 'package:flutter/material.dart';
import 'donasi_berhasil_screen.dart';

class KonfirmasiPinScreen extends StatefulWidget {
  final String title;
  final String nominal;
  final String metode;
  final String tanggal;

  const KonfirmasiPinScreen({
    super.key,
    required this.title,
    required this.nominal,
    required this.metode,
    required this.tanggal,
  });

  @override
  State<KonfirmasiPinScreen> createState() => _KonfirmasiPinScreenState();
}

class _KonfirmasiPinScreenState extends State<KonfirmasiPinScreen> {
  String pin = '';

  void addPin(String value) {
    if (pin.length < 4) {
      setState(() {
        pin += value;
      });
    }
  }

  void deletePin() {
    if (pin.isNotEmpty) {
      setState(() {
        pin = pin.substring(0, pin.length - 1);
      });
    }
  }

  Widget pinCircle(int index) {
    final filled = index < pin.length;

    return Container(
      width: 22,
      height: 22,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF154A78), width: 1.4),
      ),
      child: filled
          ? Center(
              child: Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(
                  color: Color(0xFF154A78),
                  shape: BoxShape.circle,
                ),
              ),
            )
          : null,
    );
  }

  Widget numberButton(String value) {
    return GestureDetector(
      onTap: () => addPin(value),
      child: SizedBox(
        width: 80,
        height: 55,
        child: Center(
          child: Text(
            value,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget deleteButton() {
    return GestureDetector(
      onTap: deletePin,
      child: const SizedBox(
        width: 80,
        height: 55,
        child: Center(child: Icon(Icons.backspace_outlined, size: 22)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF154A78),
      appBar: AppBar(
        backgroundColor: const Color(0xFF154A78),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Konfirmasi Pembayaran',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(28, 46, 28, 12),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(14),
            topRight: Radius.circular(14),
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: const Color(0xFFEDEDED),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.fingerprint,
                size: 66,
                color: Color(0xFF154A78),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Masukkan Pin',
              style: TextStyle(
                color: Color(0xFF154A78),
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Masukkan PIN untuk menyelesaikan transaksi',
              style: TextStyle(color: Color(0xFF154A78), fontSize: 12),
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) => pinCircle(index)),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD92F2F),
                  disabledBackgroundColor: Colors.grey.shade300,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                  elevation: 5,
                ),
                onPressed: pin.length == 4
                    ? () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DonasiBerhasilScreen(
                              title: widget.title,
                              nominal: widget.nominal,
                              metode: widget.metode,
                              tanggal: widget.tanggal,
                            ),
                          ),
                        );
                      }
                    : null,
                child: const Text(
                  'Konfirmasi',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 26),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                numberButton('1'),
                numberButton('2'),
                numberButton('3'),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                numberButton('4'),
                numberButton('5'),
                numberButton('6'),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                numberButton('7'),
                numberButton('8'),
                numberButton('9'),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [numberButton('*'), numberButton('0'), deleteButton()],
            ),
          ],
        ),
      ),
    );
  }
}
