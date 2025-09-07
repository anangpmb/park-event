// This code was modified for demo purposes.
import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/domain/models/ticket/ticket.dart';
import 'package:park_navigate/domain/models/user/user.dart';
import 'package:park_navigate/routing/routes.dart';
import 'package:park_navigate/routing/session_cubit.dart';
import 'package:park_navigate/ui/feature/auth/login/login_screen.dart';
import 'package:park_navigate/ui/feature/auth/otp/otp_screen.dart';
import 'package:park_navigate/ui/feature/auth/register/register_screen.dart';
import 'package:park_navigate/ui/feature/event/detail/event_detail_screen.dart';
import 'package:park_navigate/ui/feature/payment/invoice/payment_invoice_screen.dart';
import 'package:park_navigate/ui/feature/payment/invoice/payment_invoice_view_model.dart';
import 'package:park_navigate/ui/feature/payment/summary/payment_summary_screen.dart';
import 'package:park_navigate/ui/feature/profile/edit/profile_edit_screen.dart';
import 'package:park_navigate/ui/feature/profile/event/add_event_screen.dart';
import 'package:park_navigate/ui/feature/profile/ticket/detail/my_ticket_detail_screen.dart';
import 'package:park_navigate/ui/feature/profile/ticket/list/my_ticket_list_screen.dart';
import 'package:park_navigate/ui/feature/ticket/event/ticket_event_screen.dart';
import 'package:park_navigate/ui/feature/ticket/park/buy/ticket_park_buy_screen.dart';
import 'package:park_navigate/ui/feature/ticket/park/confirmation/ticket_park_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../ui/feature/home/home_screen.dart';

GoRouter router() => GoRouter(
  initialLocation: Routes.home,
  debugLogDiagnostics: true,
  // refreshListenable: session.,
  routes: [
    GoRoute(
      path: Routes.login,
      redirect: _redirect,
      builder: (context, state) {
        return LoginScreen();
      },
    ),
    GoRoute(
      path: Routes.register,
      builder: (context, state) {
        return RegisterScreen();
      },
    ),
    GoRoute(
      path: Routes.otp,
      builder: (context, state) {
        return OtpScreen();
      },
    ),
    GoRoute(
      path: Routes.home,
      redirect: _redirect,
      builder: (context, state) {
        return const HomeScreen();
      },
    ),
    GoRoute(
      path: Routes.ticketEvent,
      redirect: _redirect,
      builder: (context, state) {
        Event event = state.extra as Event;
        final id = state.pathParameters['id'];
        final ticket = Ticket.tickets
            .where((item) => item.id.toString() == id)
            .firstOrNull;

        if (ticket != null) {
          return TicketEventScreen(event: event, ticket: ticket);
        }
        return HomeScreen();
      },
    ),
    GoRoute(
      path: Routes.ticketPark,
      redirect: _redirect,
      builder: (context, state) {
        final id = state.pathParameters['id'];
        final ticket = Ticket.tickets
            .where((item) => item.id.toString() == id)
            .firstOrNull;
        Event event = state.extra as Event;
        return TicketParkScreen(event: event, ticket: ticket!);
      },
    ),
    GoRoute(
      path: Routes.ticketParkBuy,
      redirect: _redirect,
      builder: (context, state) {
        final id = state.pathParameters['id'];
        final ticket = Ticket.tickets
            .where((item) => item.id.toString() == id)
            .firstOrNull;

        Event event = state.extra as Event;
        return TicketParkBuyScreen(ticket: ticket!, event: event);
      },
    ),
    GoRoute(
      path: Routes.paymentSummary,
      redirect: _redirect,
      builder: (context, state) {
        final id = state.pathParameters['id'];
        final event = Event.Events.where((item) => item.id == id).firstOrNull;

        Ticket ticket = state.extra as Ticket;
        if (event != null) {
          return PaymentSummaryScreen(event: event, ticket: ticket);
        }
        return HomeScreen();
      },
    ),
    GoRoute(
      path: Routes.paymentInvoice,
      redirect: _redirect,
      builder: (context, state) {
        final id = state.pathParameters['id'];
        final event = Event.Events.where((item) => item.id == id).firstOrNull;

        Ticket ticket = state.extra as Ticket;
        if (event != null) {
          return BlocProvider(
            create: (_) => PaymentInvoiceViewModel(),
            child: PaymentInvoiceScreen(event: event, ticket: ticket),
          );
        }

        return HomeScreen();
      },
    ),
    GoRoute(
      path: Routes.eventDetail,
      redirect: _redirect,
      builder: (context, state) {
        final id = state.pathParameters['id'];
        final event = Event.Events.where((item) => item.id == id).firstOrNull;

        if (event != null) {
          return EventDetailScreen(event: event);
        } else {
          return HomeScreen();
        }
      },
    ),
    GoRoute(
      path: Routes.profileEdit,
      redirect: _redirect,
      builder: (context, state) {
        final user = state.extra as User;
        return ProfileEditScreen(user: user);
      },
    ),
    GoRoute(
      path: Routes.profileTicket,
      redirect: _redirect,
      builder: (context, state) {
        return MyTicketListScreen();
      },
    ),
    GoRoute(
      path: Routes.addEvent,
      redirect: _redirect,
      builder: (context, state) {
        return AddEventScreen();
      },
    ),
    GoRoute(
      path: Routes.profileTicketDetail,
      redirect: _redirect,
      builder: (context, state) {
        final id = state.pathParameters['id'];
        final ticket = state.extra as Ticket;
        final event = Event.Events.where((item) => item.id == id).firstOrNull;

        if (event != null) {
          return MyTicketDetailScreen(event: event, ticket : ticket);
        } else {
          return HomeScreen();
        }
      },
    ),
  ],
);

// From https://github.com/flutter/packages/blob/main/packages/go_router/example/lib/redirection.dart
Future<String?> _redirect(BuildContext context, GoRouterState state) async {
  // if the user is not logged in, they need to login
  final session = context.read<SessionCubit>();
  await session.checkSession();

  final bool loggedIn = session.state != null;
  final bool loggingIn = state.matchedLocation == Routes.login;
  print("apakah login $loggedIn");
  if (!loggedIn) {
    return Routes.login;
  }

  // if the user is logged in but still on the login page, send them to
  // the home page
  if (loggingIn) {
    return Routes.home;
  }

  // no need to redirect at all
  return null;
}
