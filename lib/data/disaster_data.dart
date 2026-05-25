import '../models/disaster_model.dart';

const List<String> disasterCategories = [
  'Tanah longsor',
  'Banjir',
  'Kebakaran',
  'Gempa bumi',
  'Gunung meletus',
  'Angin kencang',
  'Tsunami',
];

const List<DisasterModel> disasterData = [
  DisasterModel(
    category: 'Tanah longsor',
    image: 'assets/images/fotolongsor.png',
    title: 'Tanah longsor',
    location: 'Sumedang',
    time: '09 April 2026 pukul 17.30 WIB',
    status: 'Status : Darurat',
    icon: 'assets/images/icon_longsor.png',
  ),
  DisasterModel(
    category: 'Tanah longsor',
    image: 'assets/images/fotolongsor.png',
    title: 'Tanah longsor',
    location: 'Deli Serdang',
    time: '09 April 2026 pukul 14.34 WIB',
    status: 'Status : Darurat',
    icon: 'assets/images/icon_longsor.png',
  ),
  DisasterModel(
    category: 'Banjir',
    image: 'assets/images/fotobanjir.png',
    title: 'Banjir',
    location: 'Tangerang',
    time: '05 April 2026 pukul 23.43 WIB',
    status: 'Status : Dalam penanganan',
    icon: 'assets/images/icon_banjir.png',
  ),
  DisasterModel(
    category: 'Gempa bumi',
    image: 'assets/images/fotogempa.png',
    title: 'Gempa bumi',
    location: 'Sumatera',
    time: '25 November 2025 pukul 10.00 WIB',
    status: 'Status : Selesai',
    icon: 'assets/images/icon_gempa.png',
  ),
  DisasterModel(
    category: 'Kebakaran',
    image: 'assets/images/fotokebakaran.png',
    title: 'Kebakaran',
    location: 'Riau',
    time: '20 Agustus 2025 pukul 12.00 WIB',
    status: 'Status : Selesai',
    icon: 'assets/images/icon_kebakaran.png',
  ),
];
