import 'package:freezed_annotation/freezed_annotation.dart';

part 'ticket.freezed.dart';

part 'ticket.g.dart';

@freezed
abstract class Ticket with _$Ticket {
  const factory Ticket(
      {required int id,
      required String category,
      required int price,
      bool? isParking,
      List<String>? benefits}) = _Ticket;

  factory Ticket.fromJson(Map<String, Object?> json) => _$TicketFromJson(json);

  static List<Ticket> tickets = [
    Ticket(id: 1, category: "VVIP", price: 500000, benefits: [
      "Akses ke area depan panggung.",
      "Kursi khusus yang lebih nyaman.",
      "Free Official merchandise eksklusif.",
      "Jalur masuk prioritas."
    ]),
    Ticket(id: 2, category: "VIP", price: 350000, benefits: [
      "Kursi khusus yang lebih nyaman.",
      "Free Official merchandise eksklusif.",
      "Jalur masuk prioritas."
    ]),
    Ticket(id: 3, category: "Basic", price: 150000, benefits: [
      "Free Official merchandise eksklusif.",
      "Jalur masuk prioritas."
    ]),
  ];
}
