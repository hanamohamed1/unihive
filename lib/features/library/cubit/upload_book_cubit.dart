import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:file_picker/file_picker.dart';
part 'upload_book_state.dart';

class UploadBookCubit extends Cubit<UploadBookState> {
  UploadBookCubit() : super(UploadBookInitial());

  Future<void> uploadBook({
    required String title,
    required String year,
    required String term,
    required String uploadedBy,
  }) async {
    emit(UploadBookLoading());

    try {
      // اختر ملف PDF من الجهاز
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (result != null && result.files.single.path != null) {
        File file = File(result.files.single.path!);

        // اسم الملف
        String fileName = '${DateTime.now().millisecondsSinceEpoch}.pdf';

        // ارفع على Firebase Storage
        final storageRef = FirebaseStorage.instance.ref().child(
          'books/$fileName',
        );
        await storageRef.putFile(file);

        // احصل على رابط التحميل
        final pdfUrl = await storageRef.getDownloadURL();

        // احفظ البيانات في Firestore
        await FirebaseFirestore.instance.collection('books').add({
          'title': title,
          'pdfUrl': pdfUrl,
          'year': year,
          'term': term,
          'uploadedBy': uploadedBy,
          'timestamp': FieldValue.serverTimestamp(),
        });

        emit(UploadBookSuccess());
      } else {
        emit(UploadBookError("لم يتم اختيار أي ملف"));
      }
    } catch (e) {
      emit(UploadBookError("حدث خطأ أثناء رفع الكتاب: ${e.toString()}"));
    }
  }
}
