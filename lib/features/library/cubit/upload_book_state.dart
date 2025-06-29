part of 'upload_book_cubit.dart';

abstract class UploadBookState {}

class UploadBookInitial extends UploadBookState {}

class UploadBookLoading extends UploadBookState {}

class UploadBookSuccess extends UploadBookState {}

class UploadBookError extends UploadBookState {
  final String message;
  UploadBookError(this.message);
}
