import 'package:flutter_bloc/flutter_bloc.dart';
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  String _role = '';

  String get role => _role;

  void setRole(String newRole) {
    _role = newRole;
    emit(AuthRoleLoaded(newRole));
  }
}
