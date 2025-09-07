import 'package:latlong2/latlong.dart';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'event.freezed.dart';

part 'event.g.dart';

@freezed
abstract class Event with _$Event {
  const factory Event({
    required String id,
    required String title,
    required String description,
    required DateTime date,
    required String venue,
    required LatLng location,
    required double price,
    required String imageUrl,
  }) = _Event;

  factory Event.fromJson(Map<String, Object?> json) => _$EventFromJson(json);

  static List<Event> Events = [
    Event(
      id: '1',
      title: 'Music Festival Jakarta',
      description:
          'Festival musik terbesar di Jakarta dengan artis internasional',
      date: DateTime.now().add(Duration(days: 7)),
      venue: 'Gelora Bung Karno Stadium',
      location: LatLng(-6.2185, 106.8014),
      price: 150000,
      imageUrl: 'https://springboard.id/wp-content/uploads/2023/02/HITC.jpg',
    ),
    Event(
      id: '2',
      title: 'Pestapora 2025',
      description: "TENTANG PESTAPORA\nMARI BERPESTAPORA\n\nPestapora adalah selebrasi terbaru pertunjukkan musik Indonesia yang diselenggarakan oleh Boss Creator. Perayaan musik di tahun keempat yang akan diselenggarakan selama tiga hari mulai tanggal 5, 6, 7 September 2025.\nPuluhan ribu pengunjung, ratusan guest star, dan beragam kegiatan seru memberikan pengalaman yang berbeda untuk sebuah selebrasi perayaan musik.\n\nBe ready, artinya persiapin diri! Dimulai dari ambil cuti selama 3 hari dan amanin tiket buat September nanti 🥭🍉🥥🍇.",
      date: DateTime.now().add(Duration(days: 14)),
      venue: 'Jakarta Convention Center',
      location: LatLng(-6.2297, 106.8070),
      price: 300000,
      imageUrl:
          'https://media.suara.com/pictures/653x366/2025/09/04/78884-pestapora-2025.webp',
    ),
    Event(
      id: '3',
      title: 'DWP 2025',
      description:
          "Djakarta Warehouse Project (DWP) 2024 dijadwalkan berlangsung pada 13 hingga 15 Desember 2024 di Jakarta International Expo (JIExpo), Kemayoran. "
              "Sebagai salah satu festival musik elektronik terbesar di Asia, acara ini menghadirkan berbagai kegiatan serta inovasi menarik tahun ini.",
      date: DateTime.now().add(Duration(days: 21)),
      venue: 'Kemang Village',
      location: LatLng(-6.2615, 106.8106),
      price: 75000,
      imageUrl:
          'https://beritanasional.com/storage/2024/12/dwp-2024-festival-musik-elektronik-dengan-sensasi-futuristis-dan-ragam-inovasi-baru-14122024-144650.jpg',
    ),
  ];
}
