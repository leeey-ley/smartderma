import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class CloudinaryService {
  final String cloudName = 'dq4rigm50'; // your Cloudinary cloud name
  final String uploadPreset = 'user_profiles'; // your unsigned preset

  /// Uploads an image file to Cloudinary and returns the secure URL if successful
  Future<String?> uploadImage(File imageFile) async {
    try {
      final url = Uri.parse('https://api.cloudinary.com/v1_1/$cloudName/image/upload');

      // Prepare multipart request
      var request = http.MultipartRequest('POST', url)
        ..fields['upload_preset'] = uploadPreset
        ..files.add(await http.MultipartFile.fromPath('file', imageFile.path));

      final response = await request.send();

      if (response.statusCode == 200) {
        final resStr = await response.stream.bytesToString();
        final data = jsonDecode(resStr);
        return data['secure_url'] as String?;
      } else {
        print('Cloudinary upload failed with status: ${response.statusCode}');
        final resStr = await response.stream.bytesToString();
        print('Response body: $resStr'); // shows error details
        return null;
      }
    } catch (e) {
      print('Error uploading image to Cloudinary: $e');
      return null;
    }
  }
}
