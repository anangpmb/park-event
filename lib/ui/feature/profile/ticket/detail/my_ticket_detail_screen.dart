import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/domain/models/ticket/ticket.dart';
import 'package:park_navigate/generated/assets.dart';
import 'package:park_navigate/ui/feature/profile/ticket/detail/component/my_ticket_info.dart';
import 'package:park_navigate/ui/feature/ticket/event/component/ticket_detail_card.dart';
import 'package:park_navigate/utils/res/colors.dart';
import 'package:go_router/go_router.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

class MyTicketDetailScreen extends StatelessWidget {
  final Event event;
  final Ticket ticket;

  MyTicketDetailScreen({super.key, required this.event, required this.ticket});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            context.pop();
          },
          child: Icon(Icons.arrow_back),
        ),
        title: Text(''),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        minimum: EdgeInsets.all(16),
        child: Container(
          decoration: BoxDecoration(
            color: isDark
                ? Colors.transparent
                : MyColors.blue_light.withAlpha(100),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: MyColors.outline_park, width: 1),
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  SizedBox(
                    height: 220,
                    child: PrettyQrView.data(
                      data: event.title,
                      decoration: PrettyQrDecoration(
                        background: isDark ? Colors.white : Colors.transparent,
                        image: PrettyQrDecorationImage(
                          image: AssetImage(Assets.imgHomeOrnamentMusic),
                        ),
                        quietZone: PrettyQrQuietZone.standart,
                      ),
                    ),
                  ),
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
                  MyTicketInfo(ticket: ticket, event: event),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
