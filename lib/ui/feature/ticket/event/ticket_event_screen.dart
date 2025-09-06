import 'dart:ui' as ui;

import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/domain/models/ticket/ticket.dart';
import 'package:park_navigate/generated/assets.dart';
import 'package:park_navigate/routing/routes.dart';
import 'package:park_navigate/ui/feature/ticket/event/component/ticket_detail_card.dart';
import 'package:park_navigate/utils/helper/ext_int.dart';
import 'package:park_navigate/utils/res/colors.dart';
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
                      child: TicketDetailCard(event: event, ticket: ticket),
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
}
