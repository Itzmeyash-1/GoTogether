import 'dart:io';
import 'package:dio/dio.dart';

class CloudinaryService {
  static const String cloudName = "dj93j2llr";
  static const String uploadPreset = "gotogether";

  static Future<String?> uploadFile({
    required File file,
    required String folder,
  }) async {
    try {
      final dio = Dio();

      final formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(
          file.path,
          filename: file.path.split('/').last,
        ),
        "upload_preset": uploadPreset,
        "folder": folder,
      });

      final response = await dio.post(
        // auto supports images, videos, pdfs, etc.
        "https://api.cloudinary.com/v1_1/$cloudName/auto/upload",
        data: formData,
      );
      print("Cloudinary Response: ${response.data}");


      if (response.statusCode == 200) {
        return response.data["secure_url"] as String?;
      }
      return null;
    } catch (e) {
      // You can route this to your logger
       print("Cloudinary Error: $e");
      return null;
    }
  }
}
