import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_state.dart';

/// Handles user authentication logic including login and logout
class LoginCubit extends Cubit<LoginState> {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  LoginCubit({
    FirebaseAuth? auth,
    FirebaseFirestore? firestore,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _firestore = firestore ?? FirebaseFirestore.instance,
        super(LoginInitial());

  /// Authenticates user with email and password
  /// [email] - User's email address
  /// [password] - User's password
  /// [rememberMe] - Whether to save login credentials
  Future<void> loginUser(
    String email,
    String password, {
    bool rememberMe = false,
  }) async {
    emit(LoginLoading());

    try {
      // Validate inputs
      final validationError = _validateInputs(email, password);
      if (validationError != null) {
        emit(LoginError(validationError));
        return;
      }

      // Handle existing session
      await _handleExistingSession();

      // Authenticate with Firebase
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final uid = userCredential.user!.uid;

      // Save user data
      await _saveUserData(uid, email);

      // Handle remember me functionality
      await _handleRememberMe(rememberMe, email, password);

      emit(LoginSuccess());
    } on FirebaseAuthException catch (e) {
      emit(LoginError(_getAuthErrorMessage(e)));
    } on FirebaseException catch (e) {
      emit(LoginError(_getFirestoreErrorMessage(e)));
    } catch (e) {
      emit(LoginError('An unexpected error occurred'));
    }
  }

  /// Logs out the current user
  Future<void> logout() async {
    try {
      await _auth.signOut();
      await _clearLoginCredentials();
      emit(LoginInitial());
    } catch (e) {
      emit(LoginError('Failed to logout'));
    }
  }

  // Validates email and password inputs
  String? _validateInputs(String email, String password) {
    if (email.isEmpty || password.isEmpty) {
      return 'Email and password are required';
    }

    if (!RegExp(r'^[\w.-]+@([\w-]+\.)+[\w-]{2,}$').hasMatch(email)) {
      return 'Invalid email format';
    }

    if (password.length < 6) {
      return 'Password must be at least 6 characters';
    }

    return null;
  }

  // Handles existing user session
  Future<void> _handleExistingSession() async {
    if (_auth.currentUser != null) {
      try {
        await _auth.signOut();
      } catch (e) {
        // Continue with login attempt anyway
      }
    }
  }

  // Saves user data to SharedPreferences and updates Firebase user profile
  Future<void> _saveUserData(String uid, String email) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      final userData = doc.data();

      if (userData != null) {
        final prefs = await SharedPreferences.getInstance();
        final userName = userData['name'] ?? '';

        // Update Firebase user profile with name
        await _auth.currentUser?.updateDisplayName(userName);

        await Future.wait([
          prefs.setString('userRole', userData['role'] ?? ''),
          prefs.setString('userName', userName),
          prefs.setString('userEmail', userData['email'] ?? ''),
          prefs.setString('userDepartment', userData['department'] ?? ''),
          prefs.setString('userLevel', userData['academic_year'] ?? ''),
          prefs.setString('userUniversity', userData['university'] ?? ''),
          prefs.setString('userCollege', userData['college'] ?? ''),
        ]);

        print('User data saved: $userName (${userData['role']})');
      } else {
        emit(LoginError('User data not found'));
      }
    } catch (e) {
      // Silently fail - user can still login without this data
      print('Error saving user data: $e');
    }
  }

  // Handles remember me functionality
  Future<void> _handleRememberMe(
      bool rememberMe, String email, String password) async {
    if (rememberMe) {
      await _saveLoginCredentials(email, password);
    } else {
      await _clearLoginCredentials();
    }
  }

  // Gets user-friendly auth error message
  String _getAuthErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No user found for that email.';
      case 'wrong-password':
        return 'Wrong password provided for that user.';
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'user-disabled':
        return 'This user account has been disabled.';
      case 'too-many-requests':
        return 'Too many requests. Try again later.';
      default:
        return e.message ?? 'An unknown error occurred.';
    }
  }

  // Gets user-friendly firestore error message
  String _getFirestoreErrorMessage(FirebaseException e) {
    switch (e.code) {
      case 'permission-denied':
        return 'Access denied. Please contact administrator.';
      case 'unavailable':
        return 'Service temporarily unavailable. Please try again.';
      default:
        return e.message ?? 'A database error occurred.';
    }
  }

  // Saves login credentials to secure storage
  Future<void> _saveLoginCredentials(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('savedEmail', email);
    await prefs.setString('savedPassword', password);
  }

  // Clears saved login credentials
  Future<void> _clearLoginCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('savedEmail');
    await prefs.remove('savedPassword');
  }
}
