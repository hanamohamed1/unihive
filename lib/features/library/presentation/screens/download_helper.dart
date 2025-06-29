import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class DownloadHelper {
  static Future<void> downloadBook(String url, String filename) async {
    final status = await Permission.storage.request(); // نطلب إذن التخزين

    if (!status.isGranted) {
      throw Exception("Storage permission denied");
    }

    final dir = await getExternalStorageDirectory(); 
    final path = "${dir!.path}/$filename";

    final dio = Dio(); 
    await dio.download(url, path); 
  }
}
