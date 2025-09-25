import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class OcrSpaceService {
  static const String apiKey = 'K87540681988957'; // Replace with your OCR.Space key

  static Future<String> extractText(File imageFile) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('https://api.ocr.space/parse/image'),
    );

    request.headers['apikey'] = apiKey;
    request.files.add(await http.MultipartFile.fromPath('file', imageFile.path));
    request.fields['language'] = 'eng';

    final response = await request.send();
    final result = await http.Response.fromStream(response);

    if (result.statusCode == 200) {
      final data = jsonDecode(result.body);
      final parsedText = data['ParsedResults'][0]['ParsedText'];
      return parsedText;
    } else {
      throw Exception('Failed to extract text');
    }
  }
}