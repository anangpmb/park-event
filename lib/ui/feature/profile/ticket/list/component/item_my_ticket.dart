import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/domain/models/ticket/ticket.dart';
import 'package:park_navigate/generated/assets.dart';
import 'package:park_navigate/routing/routes.dart';
import 'package:park_navigate/utils/res/colors.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ItemMyTicket extends StatelessWidget {
  final Event event;
  final Ticket ticket;

  const ItemMyTicket({super.key, required this.event, required this.ticket});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: MyColors.grey.withAlpha(100)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tiket • ${ticket.category}',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : Colors.grey[800],
                ),
              ),
              SizedBox(height: 16),
              Text(
                event.title,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : MyColors.primary_dark,
                ),
              ),
              SizedBox(height: 12),
              Row(
                children: [
                  SvgPicture.asset(
                    Assets.iconLocation,
                    width: 16,
                    colorFilter: ColorFilter.mode(
                      isDark ? Colors.white : MyColors.primary_dark,
                      BlendMode.srcIn,
                    ),
                  ),
                  SizedBox(width: 6),
                  Text(
                    event.venue,
                    style: TextStyle(
                      fontSize: 15,
                      color: isDark ? Colors.white : MyColors.primary_dark,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Text(
                '14 Sep 2025 | 19:00 - 23:00 WIB',
                style: TextStyle(
                  color: MyColors.accent_dark,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 16),
              DottedLine(
                direction: Axis.horizontal,
                alignment: WrapAlignment.center,
                lineLength: double.infinity,
                lineThickness: 2.0,
                dashColor: MyColors.grey.withAlpha(100),
                dashLength: 8.0,
                dashRadius: 0.0,
                dashGapLength: 6.0,
              ),
              SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 40,
                child: ElevatedButton(
                  onPressed: () {
                    context.push(Routes.profileTicketDetail.replaceAll(":id", event.id), extra: ticket);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark
                        ? MyColors.primary
                        : MyColors.yellow,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Detail Tiket',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
