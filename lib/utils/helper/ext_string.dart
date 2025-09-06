import 'package:park_navigate/utils/res/strings.dart';

extension SessionRole on String? {
  bool isUser() {
    return this == Strings.ROLE_USER;
  }

  bool isEO() {
    return this == Strings.ROLE_USER;
  }

  bool isLogin() {
    return this != null;
  }
}
