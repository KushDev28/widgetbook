import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mocktail/mocktail.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'package:widgetbook_pod/feature/presentation/LoginScreen.dart';
import 'package:widgetbook_pod/feature/provider/login_provider.dart';

/// --------------------------
/// 1️⃣ Mock LoginNotifier
/// --------------------------
class MockLoginNotifier extends Mock implements LoginNotifier {}

/// --------------------------
/// 2️⃣ Fake LoginState helper
/// --------------------------
LoginState fakeLoginState({
  bool isLoading = false,
  String? error,
}) {
  return LoginState(
    isLoading: isLoading,
    error: error,
  );
}

/// --------------------------
/// 3️⃣ Widgetbook UseCases
/// --------------------------

@widgetbook.UseCase(
  name: 'Login – Idle',
  type: LoginScreen,
  path: 'screens/login_screen',
)
Widget loginIdle(BuildContext context) {
  final mock = MockLoginNotifier();

  when(() => mock.state).thenReturn(fakeLoginState());
  when(() => mock.login(
    email: any(named: 'email'),
    password: any(named: 'password'),
  )).thenAnswer((_) async {});

  return ProviderScope(
    overrides: [
      loginNotifierProvider.overrideWith(() => mock),
    ],
    child: const LoginScreen(),
  );
}

@widgetbook.UseCase(
  name: 'Login – Loading',
  type: LoginScreen,
  path: 'screens/login_screen',
)
Widget loginLoading(BuildContext context) {
  final mock = MockLoginNotifier();

  when(() => mock.state).thenReturn(
    fakeLoginState(isLoading: true),
  );

  return ProviderScope(
    overrides: [
      loginNotifierProvider.overrideWith(() => mock),
    ],
    child: const LoginScreen(),
  );
}

@widgetbook.UseCase(
  name: 'Login – Error',
  type: LoginScreen,
  path: 'screens/login_screen',
)
Widget loginError(BuildContext context) {
  final mock = MockLoginNotifier();

  when(() => mock.state).thenReturn(
    fakeLoginState(error: 'Invalid credentials'),
  );

  return ProviderScope(
    overrides: [
      loginNotifierProvider.overrideWith(() => mock),
    ],
    child: const LoginScreen(),
  );
}
