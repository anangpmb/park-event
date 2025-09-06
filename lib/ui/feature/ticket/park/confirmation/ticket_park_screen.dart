import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/domain/models/ticket/ticket.dart';
import 'package:park_navigate/generated/assets.dart';
import 'package:park_navigate/routing/routes.dart';
import 'package:park_navigate/utils/res/colors.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class TicketParkScreen extends StatelessWidget {
  final Event event;
  final Ticket ticket;

  TicketParkScreen({super.key, required this.event, required this.ticket});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
            onTap: () {
              context.pop();
            },
            child: Icon(Icons.arrow_back)),
      ),
      body: SafeArea(
          minimum: EdgeInsets.all(24),
          child: Container(
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: MyColors.outline_park)),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: SvgPicture.asset(
                      Assets.imgStateParking,
                      height: 180,
                      width: 208,
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  Text(
                    "Tiket Parkir Kendaraan",
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  Text(
                    "Apakah Anda ingin memesan tiket parkir untuk kendaraan anda nanti?",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: MyColors.text_info),
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: ElevatedButton(
                          onPressed: () async {
                            context.push(Routes.ticketParkBuy.replaceAll(":id", ticket.id.toString()), extra: event);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                MyColors.button_park_positive.withAlpha(200),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Iya',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 16,
                      ),
                      Expanded(
                        flex: 1,
                        child: ElevatedButton(
                          onPressed: () async {
                            Ticket existingTicket = ticket;
                            existingTicket = ticket.copyWith(isParking: false);
                            context.push(
                              Routes.paymentSummary.replaceAll(":id", ticket.id.toString()),
                              extra: existingTicket,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: MyColors.button_park_negative,
                            foregroundColor: MyColors.button_park_positive,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Tidak',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          )),
    );
  }
}
