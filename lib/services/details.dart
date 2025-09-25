import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ui_design/services/result_screen.dart';
import '../result_screen.dart';
import 'huggingface.dart';
import 'ocr.dart';

class ScanScreen extends StatelessWidget {
  const ScanScreen({super.key});

  void pickAndScanImage(BuildContext context) async {
// 1. Pick image
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile == null) return;

    final scannedText=await OcrSpaceService.extractText(File(pickedFile.path));
// 2. Extract text using OCR.Space
    String ocrText = await OcrSpaceService.extractText(File(pickedFile.path));

// 3. Summarize using HuggingFace
    String summary = await HuggingFaceService.summarizeText(ocrText);

// 4. Navigate to ResultScreen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(ocrText: scannedText,
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scan Document"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.camera_alt),
          label: const Text("Pick & Scan Image"),
          onPressed: () => pickAndScanImage(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          ),
        ),
      ),
    );
  }
}