import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SessionCubit extends Cubit<String?> {
  final FlutterSecureStorage _secureStorage;

  SessionCubit(this._secureStorage) : super(null);

  static const String roleKey = 'role';

  Future<void> checkSession() async {
    try {
      final token = await _secureStorage.read(key: roleKey);
      if (token != null) {
        emit(token);
      } else {
        emit(null);
      }
    }catch (_){
      await _secureStorage.deleteAll();
      emit(null);
    }
  }

  Future<void> createSession(String role) async {
    await _secureStorage.write(key: roleKey, value: role);
    emit(role);
  }

  Future<void> clearSession() async {
    await _secureStorage.delete(key: roleKey);
    emit(null);
  }
}
