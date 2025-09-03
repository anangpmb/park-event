import 'dart:ui' as ui;

import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mvvm/domain/models/event/event.dart';
import 'package:flutter_mvvm/domain/models/ticket/ticket.dart';
import 'package:flutter_mvvm/generated/assets.dart';
import 'package:flutter_mvvm/routing/routes.dart';
import 'package:flutter_mvvm/utils/helper/ext_int.dart';
import 'package:flutter_mvvm/utils/res/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class TicketEventScreen extends StatelessWidget {
  final Event event;
  final Ticket ticket;

  const TicketEventScreen({
    super.key,
    required this.event,
    required this.ticket,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: ImageFiltered(
              imageFilter: ui.ImageFilter.blur(
                sigmaX: 8,
                sigmaY: 8,
                tileMode: TileMode.clamp,
              ),
              child: Image.network(event.imageUrl, fit: BoxFit.cover),
            ),
          ),
          Positioned.fill(
            child: Container(color: MyColors.primary.withAlpha(150)),
          ),
          Positioned.fill(
            top: 82,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: _buildTicketCard(context, event, ticket),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 40,
            left: 18,
            child: GestureDetector(
              onTap: () {
                context.pop();
              },
              child: Icon(Icons.arrow_back, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTicketCard(BuildContext context, Event event, Ticket ticket) {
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
              MyColors.outline_park.withAlpha(200),
              BlendMode.srcIn,
            ),
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          child: SvgPicture.asset(
            Assets.imgHomeBanner,
            colorFilter: ColorFilter.mode(
              MyColors.outline_park.withAlpha(200),
              BlendMode.srcIn,
            ),
          ),
        ),
        Positioned(
          bottom: 12,
          left: 0,
          child: SvgPicture.asset(
            Assets.imgHomeBanner,
            colorFilter: ColorFilter.mode(
              MyColors.outline_park.withAlpha(200),
              BlendMode.srcIn,
            ),
          ),
        ),
        Container(
          width: double.infinity,
          margin: EdgeInsets.only(bottom: 20),
          padding: EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 12),
          decoration: BoxDecoration(
            color: isDark
                ? MyColors.background_dark.withAlpha(155)
                : Colors.white.withAlpha(100),
            border: Border.all(color: MyColors.outline_park, width: 1),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                blurRadius: 10,
                offset: Offset(0, 2),
              ),
            ],
          ),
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
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (ticket.benefits != null) ...[
                for (var benefit in ticket.benefits!) ...[
                  SizedBox(height: 16),
                  _buildBenefitItem(context, benefit),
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
              _buildBottomSection(context, event, ticket),
              SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBenefitItem(BuildContext context, String text) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SvgPicture.asset(
          Assets.iconChevronRight,
          width: 24,
          colorFilter: ColorFilter.mode(
            isDark ? Colors.white : MyColors.primary_dark,
            BlendMode.srcIn,
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 15,
              color: isDark ? Colors.white : MyColors.primary_dark,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomSection(BuildContext context, Event event, Ticket ticket) {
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
