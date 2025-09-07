import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:park_navigate/data/repositories/user/user_repository.dart';
import 'package:park_navigate/data/repositories/user/user_repository_remote.dart';
import 'package:park_navigate/ui/feature/auth/login/login_view_model.dart';
import 'package:park_navigate/ui/feature/event/detail/event_detail_view_model.dart';
import 'package:park_navigate/ui/feature/home/home_view_model.dart';
import 'package:park_navigate/ui/feature/map/map_view_model.dart';
import 'package:park_navigate/ui/feature/payment/invoice/payment_invoice_view_model.dart';
import 'package:park_navigate/ui/feature/profile/edit/profile_edit_view_model.dart';
import 'package:park_navigate/ui/feature/profile/event/add_event_view_model.dart';
import 'package:park_navigate/ui/feature/profile/ticket/list/my_ticket_list_view_model.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/services/api_client_dio.dart';
import '../routing/session_cubit.dart';

/// Configure dependencies for remote data.
/// This dependency list uses repositories that connect to a remote server.

List<SingleChildWidget> get providersRemote {
  return [
    Provider(create: (context) => ApiClient()),
    Provider(create: (context) => const FlutterSecureStorage()),
    Provider(
      create: (context) =>
          UserRepositoryRemote(apiClient: context.read()) as UserRepository,
    ),
  ];
}

List<SingleChildWidget> get blocProvider {
  return [
    BlocProvider<SessionCubit>(
      create: (context) => SessionCubit(context.read<FlutterSecureStorage>()),
    ),
    BlocProvider<HomeViewModel>(
      create: (context) =>
          HomeViewModel(userRepository: context.read<UserRepository>()),
    ),
    BlocProvider<LoginViewModel>(create: (context) => LoginViewModel()),
    BlocProvider<EventDetailViewModel>(
      create: (context) => EventDetailViewModel(),
    ),
    BlocProvider<PaymentInvoiceViewModel>(
      create: (context) => PaymentInvoiceViewModel(),
    ),
    BlocProvider<ProfileEditViewModel>(
      create: (context) => ProfileEditViewModel(),
    ),
    BlocProvider<MyTicketListViewModel>(
      create: (context) => MyTicketListViewModel(),
    ),
    BlocProvider<MapViewModel>(
      create: (context) => MapViewModel(),
    ),
    BlocProvider<AddEventViewModel>(
      create: (context) => AddEventViewModel(),
    ),
  ];
}
