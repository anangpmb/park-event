// This code was modified for demo purposes.
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_mvvm/domain/models/event/event.dart';
import 'package:flutter_mvvm/routing/routes.dart';
import 'package:flutter_mvvm/routing/session_cubit.dart';
import 'package:flutter_mvvm/ui/feature/auth/login/login_screen.dart';
import 'package:flutter_mvvm/ui/feature/auth/otp/otp_screen.dart';
import 'package:flutter_mvvm/ui/feature/auth/register/register_screen.dart';
import 'package:flutter_mvvm/ui/feature/event/detail/event_detail_screen.dart';
import 'package:flutter_mvvm/ui/feature/payment/invoice/payment_invoice_screen.dart';
import 'package:flutter_mvvm/ui/feature/payment/summary/payment_summary_screen.dart';
import 'package:flutter_mvvm/ui/feature/ticket/event/ticket_event_screen.dart';
import 'package:flutter_mvvm/ui/feature/ticket/park/buy/ticket_park_buy_screen.dart';
import 'package:flutter_mvvm/ui/feature/ticket/park/confirmation/ticket_park_screen.dart';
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
            return const TicketEventScreen();
          },
        ),
        GoRoute(
          path: Routes.ticketPark,
          redirect: _redirect,
          builder: (context, state) {
            return const TicketParkScreen();
          },
        ),
        GoRoute(
          path: Routes.ticketParkBuy,
          redirect: _redirect,
          builder: (context, state) {
            return const TicketParkBuyScreen();
          },
        ),
        GoRoute(
          path: Routes.paymentSummary,
          redirect: _redirect,
          builder: (context, state) {
            return PaymentSummaryScreen(isParkir: true);
          },
        ),
        GoRoute(
          path: Routes.paymentInvoice,
          redirect: _redirect,
          builder: (context, state) {
            return PaymentInvoiceScreen(isParkir: true);
          },
        ),
        GoRoute(
          path: Routes.eventDetail,
          redirect: _redirect,
          builder: (context, state) {
            final id = state.pathParameters['id'];
            final event =
                Event.Events.where((item) => item.id == id).firstOrNull;

            if (event != null) {
              return EventDetailScreen(event: event);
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
  session.checkSession();

  final bool loggedIn = session.state != null;
  final bool loggingIn = state.matchedLocation == Routes.login;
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
