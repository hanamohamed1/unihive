import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unihive/features/auth/presentation/screens/login_screen.dart';
import 'package:unihive/features/auth/presentation/screens/reset_pass_screen.dart';
import 'package:unihive/features/auth/presentation/screens/splash_screen.dart';

class NavCubit extends Cubit<Widget> {
  NavCubit() : super(const SplashScreen());

  void showSplash() => emit(const SplashScreen());
  void showLogin() => emit(const LoginScreen());
  void showResetPassword() => emit(const ResetPasswordScreen());
}
