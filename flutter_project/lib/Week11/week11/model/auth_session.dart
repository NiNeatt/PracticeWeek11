import 'user.dart';

class AuthSession {
  final String token;
  final User user;
  final DateTime expirationdate;

  AuthSession({
    required this.token,
    required this.user,
    required this.expirationdate,
  });
}
