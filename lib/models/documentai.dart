import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:googleapis_auth/auth_io.dart';
import 'package:flutter/services.dart' show rootBundle;

class DocumentAIService {
  static Future<String> processDocument(File imageFile) async {
    // 1. Load Service Account JSON key
    final jsonKey = await rootBundle.loadString('assets/docuhelp-ff866-399129d72098.json');

    final credentials = ServiceAccountCredentials.fromJson(json.decode(jsonKey));

    // 2. Set Scopes
    final scopes = ['https://www.googleapis.com/auth/cloud-platform'];

    // 3. Authenticate
    final client = await clientViaServiceAccount(credentials, scopes);

    // 4. Read image as base64
    final bytes = await imageFile.readAsBytes();
    final base64Image = base64Encode(bytes);

    // 5. Replace with your correct projectId & processorId
    const projectId = 'docuhelp-ff866';
    const location = 'us'; // or your region
    const processorId = 'YOUR_PROCESSOR_ID'; // You’ll get this soon

    final endpoint =
        'https://documentai.googleapis.com/v1/projects/$projectId/locations/$location/processors/$processorId:process';

    final response = await client.post(
      Uri.parse(endpoint),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "rawDocument": {
          "content": base64Image,
          "mimeType": "image/jpeg",
        }
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['document']['text'] ?? 'No text found';
    } else {
      throw Exception('Failed to process document: ${response.body}');
    }
  }
}