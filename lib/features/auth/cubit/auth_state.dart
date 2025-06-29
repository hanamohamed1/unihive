part of 'auth_cubit.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthRoleLoaded extends AuthState {
  final String role;
  AuthRoleLoaded(this.role);
}
