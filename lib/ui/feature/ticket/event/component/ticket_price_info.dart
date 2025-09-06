import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/domain/models/ticket/ticket.dart';
import 'package:park_navigate/utils/helper/ext_int.dart';
import 'package:park_navigate/utils/res/colors.dart';
import 'package:go_router/go_router.dart';

import '../../../../../routing/routes.dart';

class TicketPriceInfo extends StatelessWidget {
  final Event event;
  final Ticket ticket;

  const TicketPriceInfo({super.key, required this.ticket, required this.event});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Harga',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: isDark ? Colors.white.withAlpha(200) : Colors.grey[800],
          ),
        ),
        SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              ticket.price.toRupiah(),
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            SizedBox(width: 8),
            Text(
              '/Orang',
              style: TextStyle(
                fontSize: 16,
                color: isDark ? Colors.white : MyColors.primary_dark,
              ),
            ),
          ],
        ),
        SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 40,
          child: ElevatedButton(
            onPressed: () {
              context.push(
                Routes.ticketPark.replaceAll(":id", ticket.id.toString()),
                extra: event,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: MyColors.yellow,
              foregroundColor: isDark ? MyColors.text_dark : Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              'Beli Tiket',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }
}
