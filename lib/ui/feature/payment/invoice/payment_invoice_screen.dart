import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:park_navigate/config/core/base_state.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/domain/models/ticket/ticket.dart';
import 'package:park_navigate/generated/assets.dart';
import 'package:park_navigate/routing/routes.dart';
import 'package:park_navigate/ui/feature/payment/invoice/payment_invoice_state.dart';
import 'package:park_navigate/ui/feature/payment/invoice/payment_invoice_view_model.dart';
import 'package:park_navigate/utils/helper/ext_int.dart';
import 'package:park_navigate/utils/res/colors.dart';
import 'package:park_navigate/utils/widget/text_label.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

class PaymentInvoiceScreen extends StatelessWidget {
  final Ticket ticket;
  final Event event;

  const PaymentInvoiceScreen({
    super.key,
    required this.ticket,
    required this.event,
  });

  @override
  Widget build(BuildContext context) {
    final int parkingFee = ticket.isParking == true ? 10000 : 0;
    final viewModel = context.read<PaymentInvoiceViewModel>();
    return BlocListener<
      PaymentInvoiceViewModel,
      BaseState<PaymentInvoiceState>
    >(
      listener: (context, state) {
        if (state is BaseSuccess<PaymentInvoiceState>) {
          if (state.data.isTimeout) {
            context.go(Routes.home);
          }

          if (state.data.isLoad) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Tiket berhasil dibeli!', style: Theme.of(context).textTheme.bodyMedium,),
                backgroundColor: MyColors.primary,
              ),
            );
          }
        }
      },
      child: Scaffold(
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
              Column(
                children: [
                  Lottie.asset(Assets.animateSuccess, width: 200, height: 200),
                  Expanded(
                    flex: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: MyColors.outline_park),
                      ),
                      child: SingleChildScrollView(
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
                                TextLabelDark(label: "Tempat", value: event.venue),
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
                              SizedBox(height: 8),
                              TextLabelDark(label: "ID Transaksi", value: "182JD73KL"),
                              SizedBox(height: 8),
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
                            ],
                          ),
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
    );
  }
}
