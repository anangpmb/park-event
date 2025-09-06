import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:park_navigate/config/core/base_state.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/domain/models/ticket/ticket.dart';
import 'package:park_navigate/ui/feature/profile/ticket/list/component/item_my_ticket.dart';
import 'package:park_navigate/ui/feature/profile/ticket/list/my_ticket_list_state.dart';
import 'package:park_navigate/ui/feature/profile/ticket/list/my_ticket_list_view_model.dart';
import 'package:park_navigate/utils/res/colors.dart';
import 'package:go_router/go_router.dart';

class MyTicketListScreen extends StatelessWidget {
  const MyTicketListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<MyTicketListViewModel>();
    final events = Event.Events;
    final tickets = Ticket.tickets;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Use a Stack to position the back button and the centered content
            Stack(
              alignment: Alignment.center, // Align children to the center
              children: [
                // Centered Segmented Control
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(4.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: isDark
                          ? MyColors.primary_dark
                          : MyColors.blue_light,
                    ),
                    child: BlocBuilder<MyTicketListViewModel, BaseState>(
                      builder: (context, state) {
                        if (state is BaseSuccess<MyTicketListState>) {
                          return Row(
                            mainAxisSize: MainAxisSize.min,
                            // Make the row shrink-wrap its children
                            children: [
                              // "Akan Datang" button
                              _buildTab(
                                context,
                                "Akan Datang",
                                state.data.selectedTab == 0,
                                () {
                                  viewModel.setSelectedTab(0);
                                },
                              ),
                              SizedBox(width: 8),
                              _buildTab(
                                context,
                                "Selesai",
                                state.data.selectedTab == 1,
                                () {
                                  viewModel.setSelectedTab(1);
                                },
                              ),
                            ],
                          );
                        } else {
                          return Container();
                        }
                      },
                    ),
                  ),
                ),

                // Positioned back button on the left
                Positioned(
                  left: 16,
                  child: GestureDetector(
                    onTap: () {
                      context.pop();
                    },
                    child: const Icon(Icons.arrow_back),
                  ),
                ),
              ],
            ),

            BlocBuilder<MyTicketListViewModel, BaseState>(
              builder: (context, state) {
                final stateSuccess = state as BaseSuccess<MyTicketListState>;
                return ListView.builder(
                  itemCount: stateSuccess.data.selectedTab == 1 ? 1 : 2,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return ItemMyTicket(
                      event: events[index],
                      ticket: tickets[index],
                    );
                  },
                );
              },
            ),
            // Other content of the screen goes here
          ],
        ),
      ),
    );
  }

  Widget _buildTab(
    BuildContext context,
    String title,
    bool isSelected,
    Function() onTap,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: isSelected
              ? isDark
                    ? MyColors.primary
                    : Colors.white
              : isDark
              ? MyColors.primary_dark
              : MyColors.blue_light, // Unselected state
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
              color: isSelected
                  ? isDark
                        ? Colors.white
                        : MyColors.blue_light
                  : isDark
                  ? MyColors.inactive_tab_on_dark
                  : Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
