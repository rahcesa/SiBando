import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'edit_profil_screen.dart';
import '../relawan/aktivitas_relawan_screen.dart';
import 'riwayat_donasi_screen.dart';
import '../auth/onboarding_screen.dart';

class ProfilScreen extends StatefulWidget {
  const ProfilScreen({super.key});

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  bool notificationEnabled = true;

  final ImagePicker _picker = ImagePicker();
  File? _profileImage;

  Future<void> pickProfileImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(
      source: source,
      imageQuality: 80,
    );

    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: const Color(0xFF154A78),
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          'Profil Saya',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 0, 22, 90),
        child: Column(
          children: [
            const SizedBox(height: 18),

            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF154A78),
                      width: 2,
                    ),
                    image: DecorationImage(
                      image: _profileImage != null
                          ? FileImage(_profileImage!)
                          : const AssetImage('assets/images/foto_profil.png')
                                as ImageProvider,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                Positioned(
                  right: 3,
                  bottom: 3,
                  child: GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(18),
                          ),
                        ),
                        builder: (context) {
                          return Container(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  'Ubah Foto Profil',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF154A78),
                                  ),
                                ),

                                const SizedBox(height: 20),

                                ListTile(
                                  leading: const Icon(Icons.camera_alt),
                                  title: const Text('Ambil dari kamera'),
                                  onTap: () {
                                    Navigator.pop(context);
                                    pickProfileImage(ImageSource.camera);
                                  },
                                ),

                                ListTile(
                                  leading: const Icon(Icons.photo),
                                  title: const Text('Pilih dari galeri'),
                                  onTap: () {
                                    Navigator.pop(context);
                                    pickProfileImage(ImageSource.gallery);
                                  },
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: const Color(0xFF154A78),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.edit,
                        color: Colors.white,
                        size: 15,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            const Text(
              'Susi Susanti',
              style: TextStyle(
                color: Color(0xFF154A78),
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),

            const Text(
              'ssusanti@gmail.com | 081234567891',
              style: TextStyle(color: Color(0xFF154A78), fontSize: 12),
            ),

            const SizedBox(height: 18),

            Row(
              children: [
                statBox(
                  icon: 'assets/images/icon_donasi.png',
                  number: '2',
                  label: 'Donasi',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RiwayatDonasiScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(width: 10),
                statBox(
                  icon: 'assets/images/icon_relawan.png',
                  number: '3',
                  label: 'Kegiatan',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AktivitasRelawanScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 18),

            menuBox(
              children: [
                menuItem(
                  icon: Icons.badge_outlined,
                  text: 'Edit profil',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EditProfilScreen(),
                      ),
                    );
                  },
                ),
                menuItem(
                  icon: Icons.notifications_none,
                  text: 'Notifikasi bencana',
                  trailing: Switch(
                    value: notificationEnabled,
                    activeColor: Colors.green,
                    onChanged: (value) {
                      setState(() {
                        notificationEnabled = value;
                      });
                    },
                  ),
                  onTap: () {},
                ),
                menuItem(
                  icon: Icons.security,
                  text: 'Keamanan akun',
                  onTap: () {},
                ),
              ],
            ),

            const SizedBox(height: 18),

            menuBox(
              children: [
                menuItem(
                  icon: Icons.groups,
                  text: 'Aktivitas relawan',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AktivitasRelawanScreen(),
                      ),
                    );
                  },
                ),
                menuItem(
                  icon: Icons.volunteer_activism,
                  text: 'Riwayat donasi',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RiwayatDonasiScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD92F2F),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(7),
                  ),
                ),
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OnboardingScreen(),
                    ),
                    (route) => false,
                  );
                },
                child: const Text(
                  'Keluar',
                  style: TextStyle(
                    color: Colors.white,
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

  Widget statBox({
    required String icon,
    required String number,
    required String label,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 72,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFCAD8E8),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Row(
            children: [
              Image.asset(icon, width: 42, height: 42),
              const SizedBox(width: 14),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    number,
                    style: const TextStyle(
                      color: Color(0xFF154A78),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    label,
                    style: const TextStyle(
                      color: Color(0xFF154A78),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget menuBox({required List<Widget> children}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFCAD8E8),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(children: children),
    );
  }

  Widget menuItem({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    Widget? trailing,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        child: Row(
          children: [
            Icon(icon, color: Color(0xFF154A78), size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  color: Color(0xFF154A78),
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
            if (trailing != null) trailing,
          ],
        ),
      ),
    );
  }
}
