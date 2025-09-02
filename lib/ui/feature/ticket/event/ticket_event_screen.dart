import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mvvm/generated/assets.dart';
import 'package:flutter_mvvm/routing/routes.dart';
import 'package:flutter_mvvm/utils/res/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class TicketEventScreen extends StatelessWidget {
  const TicketEventScreen({super.key});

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
        child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: _buildTicketCard(context),
                  ),
                ),
              ],
            )),
      ),
    );
  }

  Widget _buildTicketCard(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.only(left: 24, right: 24, top: 24, bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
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
            'Tiket • VIP',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey[800],
            ),
          ),
          SizedBox(height: 16),
          Text(
            'Bandung Indie Fest',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: MyColors.primary_dark,
            ),
          ),
          SizedBox(height: 12),
          Row(
            children: [
              SvgPicture.asset(
                Assets.iconLocation,
                width: 16,
              ),
              SizedBox(width: 6),
              Text(
                'Sabuga ITB, Bandung',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 15,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            '14 Sep 2025 | 19:00 - 23:00 WIB',
            style: TextStyle(
              color: Color(0xFFFF6B6B),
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
              color: Colors.grey[800],
            ),
          ),
          SizedBox(height: 16),
          _buildBenefitItem(context, 'Akses ke area depan panggung.'),
          SizedBox(height: 12),
          _buildBenefitItem(context, 'Kursi khusus yang lebih nyaman.'),
          SizedBox(height: 12),
          _buildBenefitItem(context, 'Free Official merchandise eksklusif.'),
          SizedBox(height: 12),
          _buildBenefitItem(context, 'Jalur masuk prioritas.'),
          SizedBox(
            height: 24,
          ),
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
          _buildBottomSection(context),
          SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildBenefitItem(BuildContext context, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SvgPicture.asset(Assets.iconChevronRight, width: 24),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey[700],
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Harga',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.grey[800],
          ),
        ),
        SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'Rp350.000',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(width: 8),
            Text(
              '/Orang',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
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
              // Handle ticket purchase
              // _showPurchaseDialog();
              context.push(Routes.ticketPark);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: MyColors.yellow,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              'Beli Tiket',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
