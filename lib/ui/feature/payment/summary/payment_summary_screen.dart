import 'dart:ui' as ui;

import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/domain/models/ticket/ticket.dart';
import 'package:park_navigate/generated/assets.dart';
import 'package:park_navigate/routing/routes.dart';
import 'package:park_navigate/utils/helper/ext_int.dart';
import 'package:park_navigate/utils/res/colors.dart';
import 'package:park_navigate/utils/widget/text_label.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class PaymentSummaryScreen extends StatelessWidget {
  final Ticket ticket;
  final Event event;

  const PaymentSummaryScreen({
    super.key,
    required this.event,
    required this.ticket,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final parkingFee = ticket.isParking == true ? 10000 : 0;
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
          Positioned(
            top: 92,
            left: 24,
            right: 24,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  bottom: 0,
                  right: 0,
                  child: SvgPicture.asset(
                    Assets.imgHomeBanner,
                    colorFilter: ColorFilter.mode(
                      MyColors.outline_park.withAlpha(100),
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
                      MyColors.outline_park.withAlpha(100),
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  child: SvgPicture.asset(
                    Assets.imgHomeBanner,
                    colorFilter: ColorFilter.mode(
                      MyColors.outline_park.withAlpha(100),
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: isDark
                        ? MyColors.background_dark.withAlpha(155)
                        : Colors.white.withAlpha(100),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: MyColors.outline_park),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Detail Pembayaran",
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 16),
                        Text(
                          "Tiket Konser",
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 8),
                        TextLabelDark(
                          label: "Tiket ${ticket.category}",
                          value: ticket.price.toRupiah(),
                        ),
                        TextLabelDark(label: "Jumlah", value: "1 Tiket"),
                        TextLabelDark(label: "Tanggal", value: "14 Sep 2025"),
                        TextLabelDark(label: "Tempat", value: event.venue),
                        if (ticket.isParking == true) ...[
                          SizedBox(height: 8),
                          Text(
                            "Tiket Parkir Kendaraan",
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 8),
                          TextLabelDark(label: "Harga", value: "Rp10.000"),
                          TextLabelDark(label: "Tanggal", value: "14 Sep 2025"),
                          TextLabelDark(
                            label: "Tempat",
                            value: "Sabuga ITB, Bandung",
                          ),
                        ],
                        SizedBox(height: 16),
                        DottedLine(
                          direction: Axis.horizontal,
                          alignment: WrapAlignment.center,
                          lineLength: double.infinity,
                          lineThickness: 2.0,
                          dashColor: MyColors.divider.withAlpha(100),
                          dashLength: 8.0,
                          dashRadius: 0.0,
                          dashGapLength: 6.0,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Total Pembayaran',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          (ticket.price + parkingFee).toRupiah(),
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        SizedBox(height: 16),
                        DottedLine(
                          direction: Axis.horizontal,
                          alignment: WrapAlignment.center,
                          lineLength: double.infinity,
                          lineThickness: 2.0,
                          dashColor: MyColors.divider.withAlpha(100),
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
                                  context.push(
                                    Routes.paymentInvoice.replaceAll(
                                      ":id",
                                      event.id,
                                    ),
                                    extra: ticket,
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: MyColors.button_park_negative
                                      .withAlpha(200),
                                  foregroundColor: isDark ? MyColors.text_dark : Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Text(
                                  'Beli',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600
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
              ],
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
