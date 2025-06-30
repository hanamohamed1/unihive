import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  Future<void> loginUser(
    String email,
    String password, {
    bool rememberMe = false,
  }) async {
    emit(LoginLoading());
    try {
      // Additional validation
      if (email.isEmpty || password.isEmpty) {
        emit(LoginError('Email and password are required'));
        return;
      }

      // Validate email format
      if (!RegExp(r'^[\w.-]+@([\w-]+\.)+[\w-]{2,}$').hasMatch(email)) {
        emit(LoginError('Invalid email format'));
        return;
      }

      // Validate password length
      if (password.length < 6) {
        emit(LoginError('Password must be at least 6 characters'));
        return;
      }

      print('Attempting login with email: $email'); // Debug print

      // Check if user is already signed in
      if (FirebaseAuth.instance.currentUser != null) {
        print('User already signed in, signing out first...'); // Debug print
        try {
          await FirebaseAuth.instance.signOut();
          print('User signed out successfully'); // Debug print
        } catch (e) {
          print('Error signing out: $e'); // Debug print
          // Continue with login attempt anyway
        }
      }

      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);

      String uid = userCredential.user!.uid;
      print('Firebase Auth successful, UID: $uid'); // Debug print

      // جلب بيانات المستخدم من Firestore
      try {
        final doc =
            await FirebaseFirestore.instance.collection('users').doc(uid).get();
        final userData = doc.data();
        if (userData != null) {
          final role = userData['role'] ?? 'Student'; // أو 'Doctor
          final prefs = await SharedPreferences.getInstance();
           await prefs.setString('userRole', role);

          await prefs.setString('userName', userData['name'] ?? '');
          await prefs.setString('userEmail', userData['email'] ?? '');
          await prefs.setString('userDepartment', userData['department'] ?? '');
          await prefs.setString('userLevel', userData['academic_year'] ?? '');
          await prefs.setString('userUniversity', userData['university'] ?? '');
          await prefs.setString('userCollege', userData['college'] ?? '');
          await prefs.setString('userRole', userData['role'] ?? '');
          
        print('User data and role saved successfully: $role');
        print('Full user data:');
        print('Name: ${userData['name'] ?? 'N/A'}');
        print('Email: ${userData['email'] ?? 'N/A'}');
        print('Department: ${userData['department'] ?? 'N/A'}');
        print('Academic Year: ${userData['academic_year'] ?? 'N/A'}');
        print('University: ${userData['university'] ?? 'N/A'}');
        print('College: ${userData['college'] ?? 'N/A'}');
        print('Role: $role');
        } else {
          print(' No user data found in Firestore for this UID');
        }
      } catch (e) {
        print(' Error fetching user data from Firestore: $e');
      }

      // Save login credentials if remember me is enabled
      if (rememberMe) {
        await _saveLoginCredentials(email, password);
      } else {
        await _clearLoginCredentials();
      }

      // Try to create or update user document directly
      try {
        await FirebaseFirestore.instance.collection('users').doc(uid).set(
          {
            'email': email,
            'role': 'Student', // Default role, can be changed later
            'createdAt': FieldValue.serverTimestamp(),
            'lastLogin': FieldValue.serverTimestamp(),
          },
          SetOptions(merge: true),
        ); // merge: true will update existing document or create new one

        print('User document created/updated successfully'); // Debug print
        emit(LoginSuccess());
      } catch (e) {
        print('Error creating/updating user document: $e'); // Debug print

        // Check if it's a permission error
        if (e.toString().contains('permission-denied') ||
            e.toString().contains('Missing or insufficient permissions')) {
          print(
            'Firestore permission denied, but authentication successful. Allowing login to proceed.',
          ); // Debug print
          emit(LoginSuccess());
        } else {
          // For other errors, still allow login but log the error
          print(
            'Firestore error, but allowing login to proceed: $e',
          ); // Debug print
          emit(LoginSuccess());
        }
      }
    } on FirebaseAuthException catch (e) {
      print('Firebase Auth Exception: ${e.code} - ${e.message}'); // Debug print
      String errorMessage;
      switch (e.code) {
        case 'user-not-found':
          errorMessage = 'No user found for that email.';
          break;
        case 'wrong-password':
          errorMessage = 'Wrong password provided for that user.';
          break;
        case 'invalid-email':
          errorMessage = 'The email address is not valid.';
          break;
        case 'user-disabled':
          errorMessage = 'This user account has been disabled.';
          break;
        case 'too-many-requests':
          errorMessage = 'Too many requests. Try again later.';
          break;
        default:
          errorMessage = e.message ?? 'An unknown error occurred.';
          break;
      }
      emit(LoginError(errorMessage));
    } on FirebaseException catch (e) {
      print('Firebase Exception: ${e.code} - ${e.message}'); // Debug print
      String errorMessage;
      switch (e.code) {
        case 'permission-denied':
          errorMessage = 'Access denied. Please contact administrator.';
          break;
        case 'unavailable':
          errorMessage = 'Service temporarily unavailable. Please try again.';
          break;
        default:
          errorMessage = e.message ?? 'A database error occurred.';
          break;
      }
      emit(LoginError(errorMessage));
    } catch (e) {
      print('Unexpected error: $e'); // Debug print
      emit(LoginError('Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> logout() async {
    try {
      await FirebaseAuth.instance.signOut();
      emit(LoginInitial());
      print('User logged out successfully'); // Debug print
    } catch (e) {
      print('Error during logout: $e'); // Debug print
      emit(LoginError('Error during logout: ${e.toString()}'));
    }
  }

  Future<void> _saveLoginCredentials(String email, String password) async {
    // Implementation of _saveLoginCredentials method
  }

  Future<void> _clearLoginCredentials() async {
    // Implementation of _clearLoginCredentials method
  }
}
