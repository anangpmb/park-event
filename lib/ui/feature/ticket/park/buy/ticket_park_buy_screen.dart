import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/domain/models/ticket/ticket.dart';
import 'package:park_navigate/routing/routes.dart';
import 'package:park_navigate/utils/res/colors.dart';
import 'package:park_navigate/utils/widget/text_label.dart';
import 'package:go_router/go_router.dart';

class TicketParkBuyScreen extends StatelessWidget {
  final Ticket ticket;
  final Event event;

  const TicketParkBuyScreen({
    super.key,
    required this.event,
    required this.ticket,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            context.pop();
          },
          child: Icon(Icons.arrow_back),
        ),
      ),
      body: SafeArea(
        minimum: EdgeInsets.all(24),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: MyColors.outline_park),
          ),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 16),
                Text(
                  "Tiket Parkir Kendaraan",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16),
                TextLabelDark(label: "Harga", value: "Rp10.000"),
                TextLabelDark(label: "Tanggal", value: "14 Sep 2015"),
                TextLabelDark(label: "Tempat", value: "Sabuga ITB, Bandung"),
                SizedBox(height: 16),
                DottedLine(
                  direction: Axis.horizontal,
                  alignment: WrapAlignment.center,
                  lineLength: double.infinity,
                  lineThickness: 2.0,
                  dashColor: MyColors.divider.withAlpha(150),
                  dashLength: 8.0,
                  dashRadius: 0.0,
                  dashGapLength: 6.0,
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: ElevatedButton(
                        onPressed: () async {
                          Ticket existingTicket = ticket;
                          existingTicket = ticket.copyWith(isParking: true);
                          context.replace(
                            Routes.paymentSummary.replaceAll(":id", ticket.id.toString()),
                            extra: existingTicket,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: MyColors.button_park_negative
                              .withAlpha(200),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'Beli',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
