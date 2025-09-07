// Copyright 2024 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

abstract final class Routes {
  static const home = '/';
  static const login = '/login';
  static const register = '/register';
  static const otp = '/otp';

  static const eventDetail = '/event/:id';
  static const ticketEvent = '/ticket/event/:id';
  static const ticketPark = '/ticket/park/:id';
  static const ticketParkBuy = '/ticket/park/:id/buy';
  static const paymentSummary = '/payment/summary/:id';
  static const paymentInvoice = '/payment/invoice/:id';

  static const profileEdit = '/profile/edit';
  static const profileTicket = '/profile/ticket';
  static const profileTicketDetail = '/profile/ticket/:id';
  static const addEvent = '/add_event';

// static const booking = '/$bookingRelative';
// static const bookingRelative = 'booking';
// static String bookingWithId(int id) => '$booking/$id';
}
