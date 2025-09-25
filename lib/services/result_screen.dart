import 'package:flutter/material.dart';
import '../services/huggingface_service.dart';
import 'huggingface.dart';

class ResultScreen extends StatefulWidget {
  final String ocrText;

  const ResultScreen({Key? key, required this.ocrText}) : super(key: key);

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  String? summary;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _generateSummary();
  }

  Future<void> _generateSummary() async {
    try {
      final result = await HuggingFaceService.summarizeText(widget.ocrText);
      setState(() {
        summary = result;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        summary = 'Error summarizing text: $e';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Document Summary'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '📄 Extracted Text:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(widget.ocrText),
              const SizedBox(height: 24),
              const Text(
                '🧠 Summary:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(summary ?? 'Summary not available'),

              SizedBox(height: 30,)
            ],
          ),
        ),
      ),
    );
  }
}