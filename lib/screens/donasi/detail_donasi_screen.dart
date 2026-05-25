import 'package:flutter/material.dart';
import 'pilih_pembayaran_screen.dart';

class DetailDonasiScreen extends StatefulWidget {
  final String image;
  final String title;
  final String status;

  const DetailDonasiScreen({
    super.key,
    required this.image,
    required this.title,
    required this.status,
  });

  @override
  State<DetailDonasiScreen> createState() => _DetailDonasiScreenState();
}

class _DetailDonasiScreenState extends State<DetailDonasiScreen> {
  final nominalController = TextEditingController();
  final messageController = TextEditingController();

  bool hideName = true;
  bool addMessage = true;

  void setNominal(String value) {
    setState(() {
      nominalController.text = value;
    });
  }

  String getNominal() {
    return nominalController.text.trim().isEmpty
        ? '0'
        : nominalController.text.trim();
  }

  @override
  void dispose() {
    nominalController.dispose();
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDCE5EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF154A78),
        centerTitle: true,
        title: const Text(
          'Detail Donasi',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    widget.image,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: const TextStyle(
                          color: Color(0xFF154A78),
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Row(
                        children: [
                          const Text(
                            'Bencana Alam ',
                            style: TextStyle(
                              color: Color(0xFF154A78),
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            widget.status,
                            style: const TextStyle(
                              color: Color(0xFFD92F2F),
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            TextField(
              controller: nominalController,
              keyboardType: TextInputType.number,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
              decoration: InputDecoration(
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(left: 18, right: 8),
                  child: Text(
                    'Rp',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 0,
                  minHeight: 0,
                ),
                hintText: '0',
                hintStyle: const TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
                filled: true,
                fillColor: const Color(0xFFCAD8E8),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 18,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFF154A78)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFF154A78)),
                ),
              ),
            ),

            const SizedBox(height: 14),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                nominalButton('50.000'),
                nominalButton('100.000'),
                nominalButton('200.000'),
                nominalButton('500.000'),
              ],
            ),

            const SizedBox(height: 18),

            infoRow(
              icon: Icons.favorite_border,
              text:
                  'Donasi Anda akan membantu meringankan beban korban memberikan harapan bagi mereka untuk bangkit kembali.',
            ),

            const Divider(),

            infoRow(
              icon: Icons.verified,
              text:
                  'Dana yang Anda berikan akan disalurkan melalui pihak yang terpercaya dan diverifikasi, sehingga bantuan dapat tepat sasaran.',
            ),

            const Divider(),

            CheckboxListTile(
              value: hideName,
              activeColor: const Color(0xFF154A78),
              onChanged: (value) {
                setState(() {
                  hideName = value!;
                });
              },
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: const Text(
                'Sembunyikan nama saya dari daftar donasi',
                style: TextStyle(color: Color(0xFF154A78), fontSize: 12),
              ),
            ),

            CheckboxListTile(
              value: addMessage,
              activeColor: const Color(0xFF154A78),
              onChanged: (value) {
                setState(() {
                  addMessage = value!;
                });
              },
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: const Text(
                'Tambahkan pesan dukungan',
                style: TextStyle(color: Color(0xFF154A78), fontSize: 12),
              ),
            ),

            TextField(
              controller: messageController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Tulis doa atau dukungan Anda',
                hintStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: Colors.white,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFF154A78)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFF154A78)),
                ),
              ),
            ),

            const SizedBox(height: 34),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD92F2F),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PilihPembayaranScreen(
                        title: widget.title,
                        nominal: 'Rp ${nominalController.text}',
                        tanggal: '02 Desember 2025',
                      ),
                    ),
                  );
                },
                child: const Text(
                  'Lanjutkan Pembayaran',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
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

  Widget nominalButton(String value) {
    return GestureDetector(
      onTap: () => setNominal(value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF154A78)),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          value,
          style: const TextStyle(
            color: Color(0xFF154A78),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget infoRow({required IconData icon, required String text}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(width: 2),
        Icon(icon, color: const Color(0xFF154A78)),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Color(0xFF154A78),
              fontSize: 12,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
