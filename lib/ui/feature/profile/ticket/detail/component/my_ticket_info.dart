import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/domain/models/ticket/ticket.dart';
import 'package:park_navigate/generated/assets.dart';
import 'package:park_navigate/ui/feature/ticket/event/component/ticket_benefit.dart';
import 'package:park_navigate/ui/feature/ticket/event/component/ticket_price_info.dart';
import 'package:park_navigate/utils/helper/date.dart';
import 'package:park_navigate/utils/helper/ext_int.dart';
import 'package:park_navigate/utils/res/colors.dart';
import 'package:park_navigate/utils/widget/text_label.dart';
import 'package:flutter_svg/svg.dart';

class MyTicketInfo extends StatelessWidget {
  final Event event;
  final Ticket ticket;

  const MyTicketInfo({super.key, required this.event, required this.ticket});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      children: [
        Positioned(
          top: 0,
          bottom: 0,
          right: 0,
          child: SvgPicture.asset(
            Assets.imgHomeBanner,
            colorFilter: ColorFilter.mode(
              MyColors.blue.withAlpha(200),
              BlendMode.srcIn,
            ),
          ),
        ),

        Column(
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
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : MyColors.primary,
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
            SizedBox(height: 8),
            Text(
              '14 Sep 2025 | 19:00 - 23:00 WIB',
              style: TextStyle(
                color: isDark ? MyColors.accent : MyColors.red_dark,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 28),
            Text(
              'Benefit:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            if (ticket.benefits != null) ...[
              for (var benefit in ticket.benefits!) ...[
                SizedBox(height: 16),
                TicketBenefit(benefit: benefit),
              ],
            ],
            SizedBox(height: 24),
            DottedLine(
              direction: Axis.horizontal,
              alignment: WrapAlignment.center,
              lineLength: double.infinity,
              lineThickness: 2.0,
              dashColor: MyColors.outline_park,
              dashLength: 8.0,
              dashRadius: 0.0,
              dashGapLength: 6.0,
            ),
            SizedBox(height: 20),
            _additionalInfo(context, ticket, event)
          ],
        ),
      ],
    );
  }

  Widget _additionalInfo(BuildContext context, Ticket ticket, Event event) {
    return Column(children: [
      TextLabelDark(label: "Tiket ${ticket.category}", value: ticket.price.toRupiah()),
      TextLabelDark(label: "Jumlah", value: "1 Tiket"),
      TextLabelDark(label: "Tanggal", value: DateUtil().setFormatDate(event.date, "dd MMM yyyy")),
      TextLabelDark(label: "Tempat", value: event.venue),
    ]);
  }
}
