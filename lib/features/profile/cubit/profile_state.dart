import 'dart:io';
import 'package:equatable/equatable.dart';

abstract class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}

class ProfileInitial extends ProfileState {
  final File? userImage;
  final String userName;
  final String userDepartment;
  final String userLevel;
  final String userEmail;
  final String userPhone;
  final String userUniversity;
  final String userCollege;
  final String userRole;

  const ProfileInitial({
    this.userImage,
    this.userName = "Menna Mohammed",
    this.userDepartment = "TIS",
    this.userLevel = "Fourth Level",
    this.userEmail = "menna.mohammed@unihive.systems",
    this.userPhone = "+20 123 456 7890",
    this.userUniversity = "Port Said University",
    this.userCollege =
        "Faculty of Management Technology and Information Systems",
    this.userRole = '',
  });

  @override
  List<Object?> get props => [
        userImage,
        userName,
        userDepartment,
        userLevel,
        userEmail,
        userPhone,
        userUniversity,
        userCollege,
        userRole,
      ];
}

class ProfileLoading extends ProfileState {
  const ProfileLoading();
}

class ProfileError extends ProfileState {
  final String message;

  const ProfileError(this.message);

  @override
  List<Object> get props => [message];
}
