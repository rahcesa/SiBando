import 'package:flutter/material.dart';
import 'konfirmasi_pin_screen.dart';

class PilihPembayaranScreen extends StatefulWidget {
  final String title;
  final String nominal;
  final String tanggal;

  const PilihPembayaranScreen({
    super.key,
    required this.title,
    required this.nominal,
    required this.tanggal,
  });

  @override
  State<PilihPembayaranScreen> createState() => _PilihPembayaranScreenState();
}

class _PilihPembayaranScreenState extends State<PilihPembayaranScreen> {
  String selectedPayment = 'QRIS';

  final List<Map<String, String>> paymentMethods = [
    {
      'name': 'QRIS',
      'icon': 'assets/images/qris.png',
      'section': 'Sering Digunakan',
    },
    {
      'name': 'DANA',
      'icon': 'assets/images/dana.png',
      'section': 'Metode Lain',
    },
    {
      'name': 'Gopay',
      'icon': 'assets/images/gopay.png',
      'section': 'Metode Lain',
    },
    {'name': 'OVO', 'icon': 'assets/images/ovo.png', 'section': 'Metode Lain'},
    {
      'name': 'Shopeepay',
      'icon': 'assets/images/shopeepay.png',
      'section': 'Metode Lain',
    },
    {
      'name': 'BCA Virtual Account',
      'icon': 'assets/images/bca.png',
      'section': 'Metode Lain',
    },
    {
      'name': 'Wonder by BNI',
      'icon': 'assets/images/bni.png',
      'section': 'Metode Lain',
    },
    {
      'name': 'Transfer Bank Lainnya',
      'icon': 'assets/images/bank.png',
      'section': 'Metode Lain',
    },
    {
      'name': 'Kartu Kredit/Debit Online',
      'icon': 'assets/images/card.png',
      'section': 'Metode Lain',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final seringDigunakan = paymentMethods
        .where((item) => item['section'] == 'Sering Digunakan')
        .toList();

    final metodeLain = paymentMethods
        .where((item) => item['section'] == 'Metode Lain')
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFF154A78),
      appBar: AppBar(
        backgroundColor: const Color(0xFF154A78),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Pilih Pembayaran',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(18, 22, 18, 16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(14),
            topRight: Radius.circular(14),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sectionTitle('Sering Digunakan'),

            ...seringDigunakan.map((item) => paymentItem(item)),

            const SizedBox(height: 18),

            sectionTitle('Metode Lain'),

            ...metodeLain.map((item) => paymentItem(item)),

            const Spacer(),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD92F2F),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                    elevation: 5,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => KonfirmasiPinScreen(
                          title: widget.title,
                          nominal: widget.nominal,
                          metode: selectedPayment,
                          tanggal: widget.tanggal,
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    'Bayar Sekarang',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }

  Widget sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF154A78),
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget paymentItem(Map<String, String> item) {
    final name = item['name']!;
    final icon = item['icon']!;

    return InkWell(
      onTap: () {
        setState(() {
          selectedPayment = name;
        });
      },
      child: Container(
        height: 48,
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Color(0xFFD4DCE6))),
        ),
        child: Row(
          children: [
            Image.asset(
              icon,
              width: 26,
              height: 26,
              errorBuilder: (context, error, stackTrace) {
                return const CircleAvatar(
                  radius: 13,
                  backgroundColor: Color(0xFFE8EEF5),
                  child: Icon(
                    Icons.payment,
                    size: 14,
                    color: Color(0xFF154A78),
                  ),
                );
              },
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Text(
                name,
                style: const TextStyle(color: Colors.black87, fontSize: 12),
              ),
            ),

            Radio<String>(
              value: name,
              groupValue: selectedPayment,
              activeColor: const Color(0xFF154A78),
              onChanged: (value) {
                setState(() {
                  selectedPayment = value!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
