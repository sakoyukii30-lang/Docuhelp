import 'dart:convert';
import 'package:http/http.dart' as http;

class HuggingFaceService {
  static const String apiKey = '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'; // 🔐 Paste your token here
  static const String apiUrl = 'https://router.huggingface.co/hf-inference/models/facebook/bart-large-cnn';

  static Future<String> summarizeText(String text) async {
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({'inputs': text}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data is List && data.isNotEmpty && data[0]['summary_text'] != null) {
        return data[0]['summary_text'];
      } else {
        return "Summary not found.";
      }
    } else {
      return "Error: ${response.statusCode} - ${response.body}";
    }
  }
}