import 'package:flutter/material.dart';

class SavedDocsScreen extends StatefulWidget {
  const SavedDocsScreen({super.key});

  @override
  State<SavedDocsScreen> createState() => _SavedDocsScreenState();
}

class _SavedDocsScreenState extends State<SavedDocsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Saved Document'),
        backgroundColor: Colors.indigo,
      ),
      body: Container(

      ),
    );
  }
}
