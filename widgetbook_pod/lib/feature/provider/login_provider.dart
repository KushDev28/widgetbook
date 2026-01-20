import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_provider.g.dart';

class LoginState {
  final bool isLoading;

  const LoginState({this.isLoading = false, String? error});

  LoginState copyWith({bool? isLoading}) {
    return LoginState(isLoading: isLoading ?? this.isLoading);
  }
}

@riverpod
class LoginNotifier extends _$LoginNotifier {

  @override
  LoginState build() {
    return const LoginState();
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    if (email.isEmpty || password.isEmpty) return;

    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds: 2));
    state = state.copyWith(isLoading: false);
  }
}
