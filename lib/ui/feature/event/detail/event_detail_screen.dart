import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:park_navigate/config/core/base_state.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/domain/models/ticket/ticket.dart';
import 'package:park_navigate/generated/assets.dart';
import 'package:park_navigate/routing/routes.dart';
import 'package:park_navigate/ui/feature/event/detail/event_detail_state.dart';
import 'package:park_navigate/ui/feature/event/detail/event_detail_view_model.dart';
import 'package:park_navigate/utils/helper/date.dart';
import 'package:park_navigate/utils/helper/ext_int.dart';
import 'package:go_router/go_router.dart';

class EventDetailScreen extends StatelessWidget {
  final Event event;

  EventDetailScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    ScrollController _scrollController = ScrollController();
    final viewModel = context.read<EventDetailViewModel>();

    return Scaffold(
      body: Container(
        child: BlocBuilder<EventDetailViewModel, BaseState>(
          builder: (context, state) {
            final successState = state as BaseSuccess<EventDetailState>;
            return Stack(
              children: [
                CustomScrollView(
                  controller: _scrollController,
                  slivers: [
                    SliverAppBar(
                      leading: InkWell(
                        onTap: () {
                          context.pop();
                        },
                        child: Icon(Icons.arrow_back, color: Colors.white),
                      ),
                      expandedHeight: 550,
                      floating: false,
                      pinned: true,
                      elevation: 0,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      flexibleSpace: FlexibleSpaceBar(
                        background: _buildHeader(context),
                      ),
                      collapsedHeight: 60,
                    ),
                    SliverToBoxAdapter(
                      child: _buildMainContent(
                        context,
                        successState.data.selectedTab,
                        (int index) {
                          viewModel.setSelectedTab(index);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                height: 300,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(event.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned.fill(top: 280, child: _buildEventDetail(context)),
      ],
    );
  }

  Widget _buildDateBadge(BuildContext context, DateTime date) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(80),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            DateUtil().setFormatDate(date, "MMM"),
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
          SizedBox(height: 4),
          Text(
            DateUtil().setFormatDate(date, "dd"),
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent(
    BuildContext context,
    int selectedTab,
    Function(int) onTap,
  ) {
    return Container(
      decoration: BoxDecoration(color: Theme.of(context).colorScheme.primary),
      padding: EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTabs(context, selectedTab, onTap),
          SizedBox(height: 20),
          _buildTabContent(context, selectedTab),
        ],
      ),
    );
  }

  Widget _buildTabs(
    BuildContext context,
    int selectedTab,
    Function(int) onTap,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(70),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTab(context, 'Deskripsi', 0, selectedTab, onTap),
            SizedBox(width: 10),
            _buildTab(context, 'Tiket', 1, selectedTab, onTap),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(
    BuildContext context,
    String title,
    int index,
    int selectedTab,
    Function(int) onTap,
  ) {
    bool isActive = selectedTab == index;
    return GestureDetector(
      onTap: () {
        onTap(index);
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isActive
                ? Theme.of(context).colorScheme.primary
                : Colors.white,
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
      style: TextStyle(height: 1.6, color: Colors.white, fontSize: 15),
    );
  }

  Widget _buildTicketTab(BuildContext context) {
    final tickets = Ticket.tickets;
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: tickets.length,
      itemBuilder: (context, index) {
        return _buildTicketType(context, tickets[index]);
      },
    );
  }

  Widget _buildTicketType(BuildContext context, Ticket ticket) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(50),
          borderRadius: BorderRadius.circular(20),
          border: BoxBorder.fromBorderSide(
            BorderSide(color: Colors.white.withAlpha(100), width: 1),
          ),
        ),
        padding: EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ticket.category,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  ticket.price.toRupiah(),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Per Orang",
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
                context.push(
                  Routes.ticketEvent.replaceAll(":id", ticket.id.toString()),
                  extra: event,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              ),
              child: Row(
                children: [
                  SvgPicture.asset(
                    Assets.iconCoupon,
                    colorFilter: ColorFilter.mode(
                      Theme.of(context).colorScheme.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                  SizedBox(width: 8,),
                  Text(
                    'Beli',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventDetail(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.title,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    Row(
                      children: [
                        Text(
                          event.venue,
                          style: TextStyle(color: Colors.white.withAlpha(150)),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                  ],
                ),
                _buildDateBadge(context, event.date),
              ],
            ),
            Row(
              children: [
                Icon(Icons.access_time, color: Colors.white, size: 16),
                SizedBox(width: 5),
                Text(
                  '19:00 - 23:00 WIB',
                  style: TextStyle(color: Colors.white.withAlpha(150)),
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              'Diselenggarakan oleh',
              style: TextStyle(color: Colors.white.withAlpha(150)),
            ),
            SizedBox(height: 8),
            Text(
              'PT. Indie Festival Indonesia',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Harga mulai dari',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withAlpha(150),
                  ),
                ),
                SizedBox(width: 10),
                Text(
                  'Rp250.000',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Divider(height: 2, color: Colors.white.withAlpha(150)),
          ],
        ),
      ),
    );
  }
}
