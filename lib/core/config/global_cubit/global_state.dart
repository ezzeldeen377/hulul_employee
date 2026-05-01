import 'package:hulul_employee/features/auth/data/models/login_response.dart';

class GlobalState {
  final UserData? user;
  final String? token;

  const GlobalState({
    this.user,
    this.token,
  });

  GlobalState copyWith({
    UserData? user,
    String? token,
  }) {
    return GlobalState(
      user: user ?? this.user,
      token: token ?? this.token,
    );
  }
}
