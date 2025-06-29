import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:path_provider/path_provider.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial(userRole: ''));

  final ImagePicker _picker = ImagePicker();

  File? userImage;
  String userName = "";
  String userDepartment = "";
  String academic_year = "";
  String userEmail = "";
  String userUniversity = "";
  String userCollege = "";
  String userRole = "";

  @override
  Future<void> close() async {
    await _saveUserData();
    super.close();
  }

  Future<void> loadUserData() async {
    emit(const ProfileLoading());

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        emit(ProfileError('User not logged in'));
        return;
      }

      await FirebaseFirestore.instance.disableNetwork();
      await FirebaseFirestore.instance.enableNetwork();

      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      if (doc.exists) {
        final data = doc.data()!;

        userName = data['name']?.toString() ?? '';
        userDepartment = data['department']?.toString() ?? '';
        academic_year = data['academic_year']?.toString() ?? '';
        userEmail = data['email']?.toString() ?? '';
        userUniversity = data['university']?.toString() ?? '';
        userCollege = data['college']?.toString() ?? '';
        userRole = data['role']?.toString() ?? '';

        final prefs = await SharedPreferences.getInstance();
        final imagePath = prefs.getString('userImagePath');
        if (imagePath != null && File(imagePath).existsSync()) {
          userImage = File(imagePath);
        }

        emit(ProfileInitial(
          userImage: userImage,
          userName: userName,
          userDepartment: userDepartment,
          userLevel: academic_year,
          userEmail: userEmail,
          userUniversity: userUniversity,
          userCollege: userCollege,
          userRole: userRole,
        ));
      } else {
        emit(ProfileError('User data not found'));
      }
    } catch (e) {
      emit(ProfileError('Error loading data from Firestore'));
    }
  }

  Future<void> _saveUserData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userName', userName);
      await prefs.setString('userDepartment', userDepartment);
      await prefs.setString('userLevel', academic_year);
      await prefs.setString('userEmail', userEmail);
      await prefs.setString('userUniversity', userUniversity);
      await prefs.setString('userCollege', userCollege);
      await prefs.setString('userRole', userRole);

      if (userImage != null) {
        await prefs.setString('userImagePath', userImage!.path);
      } else {
        await prefs.remove('userImagePath');
      }
    } catch (e) {
      print('❌ Failed to save user data: $e');
    }
  }

  Future<void> updateProfileImage(File imageFile) async {
    try {
      final appDir = await getApplicationDocumentsDirectory();
      final fileName =
          'profile_image_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final File newImage = await imageFile.copy('${appDir.path}/$fileName');

      userImage = newImage;

      if (!userImage!.existsSync()) {
        emit(ProfileError('Copied photo is not accessible'));
        return;
      }

      await _saveUserData();

      emit(ProfileInitial(
        userImage: userImage,
        userName: userName,
        userDepartment: userDepartment,
        userLevel: academic_year,
        userEmail: userEmail,
        userUniversity: userUniversity,
        userCollege: userCollege,
        userRole: userRole,
      ));
    } catch (e) {
      emit(ProfileError('Failed to update profile image.'));
    }
  }

  void clearProfileData() {
    emit(ProfileInitial(
      userImage: null,
      userName: "User Name",
      userDepartment: "Department",
      userLevel: "Level",
      userEmail: "user.email@example.com",
      userUniversity: "University",
      userCollege: "College",
      userRole: "userRole",
    ));
  }
}
