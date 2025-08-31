import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_mvvm/config/core/base_state.dart';
import 'package:flutter_mvvm/domain/models/event/event.dart';
import 'package:flutter_mvvm/ui/feature/event/detail/event_detail_state.dart';
import 'package:flutter_mvvm/ui/feature/event/detail/event_detail_view_model.dart';

class EventDetailScreen extends StatelessWidget {
  final Event event;

  EventDetailScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    ScrollController _scrollController = ScrollController();
    final viewModel = context.read<EventDetailViewModel>();

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1a5f7a),
              Color(0xFF2d8fa8),
            ],
          ),
        ),
        child: BlocBuilder<EventDetailViewModel, BaseState>(
            builder: (context, state) {
          final successState = state as BaseSuccess<EventDetailState>;

          return Stack(
            children: [
              CustomScrollView(
                controller: _scrollController,
                slivers: [
                  SliverAppBar(
                    expandedHeight: 300,
                    floating: false,
                    pinned: true,
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    flexibleSpace: FlexibleSpaceBar(
                      background: _buildHeader(successState.data.isCollapse),
                    ),
                    collapsedHeight: 120,
                  ),
                  SliverToBoxAdapter(
                    child: _buildMainContent(
                        context, successState.data.selectedTab, (int index) {
                      viewModel.setSelectedTab(index);
                    }),
                  ),
                ],
              ),
              _buildDateBadge(successState.data.isCollapse),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildHeader(bool isCollapsible) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1a5f7a).withOpacity(0.95),
            Color(0xFF2d8fa8).withOpacity(0.95),
          ],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(isCollapsible ? 15 : 20),
          bottomRight: Radius.circular(isCollapsible ? 15 : 20),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400&h=200&fit=crop',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            SizedBox(height: 15),
            AnimatedDefaultTextStyle(
              duration: Duration(milliseconds: 300),
              style: TextStyle(
                fontSize: isCollapsible ? 18 : 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              child: Text('Bandung Indie Fest'),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.location_on, color: Colors.white, size: 16),
                SizedBox(width: 5),
                Text(
                  'Sabuga ITB, Bandung',
                  style: TextStyle(color: Colors.white.withOpacity(0.9)),
                ),
              ],
            ),
            SizedBox(height: 5),
            Row(
              children: [
                Icon(Icons.access_time, color: Colors.white, size: 16),
                SizedBox(width: 5),
                Text(
                  '19:00 - 23:00 WIB',
                  style: TextStyle(color: Colors.white.withOpacity(0.9)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateBadge(bool isCollapsible) {
    return Positioned(
      top: 60,
      right: 20,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        padding: EdgeInsets.all(isCollapsible ? 6 : 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              'Sep',
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 12,
              ),
            ),
            AnimatedDefaultTextStyle(
              duration: Duration(milliseconds: 300),
              style: TextStyle(
                color: Colors.white,
                fontSize: isCollapsible ? 16 : 20,
                fontWeight: FontWeight.bold,
                height: 1,
              ),
              child: Text('14'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainContent(
      BuildContext context, int selectedTab, Function(int) onTap) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      padding: EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Diselenggarakan oleh',
            style: TextStyle(color: Colors.grey[600]),
          ),
          Text(
            'PT. Indie Festival Indonesia',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Color(0xFF1a5f7a),
              fontSize: 16,
            ),
          ),
          SizedBox(height: 15),
          Row(
            children: [
              Text(
                'Rp250.000',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1a5f7a),
                ),
              ),
              SizedBox(width: 10),
              Text(
                'Harga mulai dari',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          _buildTabs(selectedTab, onTap),
          SizedBox(height: 20),
          _buildTabContent(context, selectedTab),
        ],
      ),
    );
  }

  Widget _buildTabs(int selectedTab, Function(int) onTap) {
    return Row(
      children: [
        _buildTab('Deskripsi', 0, selectedTab, onTap(0)),
        SizedBox(width: 10),
        _buildTab('Tiket', 1, selectedTab, onTap(1)),
      ],
    );
  }

  Widget _buildTab(
      String title, int index, int selectedTab, Function(int) onTap) {
    bool isActive = selectedTab == index;
    return GestureDetector(
      onTap: () {
        onTap(index);
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? Color(0xFF1a5f7a) : Colors.transparent,
          border: Border.all(
            color: isActive ? Color(0xFF1a5f7a) : Colors.grey[300]!,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent(BuildContext context, int selectedTab) {
    if (selectedTab == 0) {
      return _buildDescriptionTab();
    } else {
      return _buildTicketTab(context);
    }
  }

  Widget _buildDescriptionTab() {
    return Text(
      'Bandung Indie Fest adalah perayaan musik indie terbesar di kota kembang yang menghadirkan deretan band dan musisi indie ternama dari seluruh Indonesia. Nikmati suasana konser yang hangat namun penuh energi, lengkap dengan tata panggung artistik, pencahayaan dramatis, dan area kuliner lokal yang siap memanjakan lidah. Rasakan getaran musik akustik, folk, hingga rock alternatif di satu panggung yang akan membuat Minggu Anda tak terlupakan.\n\n14 September 2025 | 19:00 - 23:00 WIB',
      style: TextStyle(
        height: 1.6,
        color: Colors.grey[700],
        fontSize: 15,
      ),
    );
  }

  Widget _buildTicketTab(BuildContext context) {
    return Column(
      children: [
        _buildTicketType(context, 'Tiket • VIP', 'Rp350.000', 'Per Orang'),
        SizedBox(height: 15),
        _buildTicketType(context, 'Tiket • Regular', 'Rp250.000', 'Per Orang'),
      ],
    );
  }

  Widget _buildTicketType(
      BuildContext context, String type, String price, String per) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1a5f7a),
            Color(0xFF2d8fa8),
          ],
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                type,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 5),
              Text(
                price,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                per,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 12,
                ),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () {
              // Handle ticket purchase
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Membeli tiket $type')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white.withOpacity(0.2),
              foregroundColor: Colors.white,
              side: BorderSide(color: Colors.white.withOpacity(0.3)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            ),
            child: Text(
              'Beli Tiket',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
