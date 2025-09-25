import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'scanned_doc.dart';

class SavedDocsScreen extends StatefulWidget {
  const SavedDocsScreen({super.key});

  @override
  State<SavedDocsScreen> createState() => _SavedDocsScreenState();
}

class _SavedDocsScreenState extends State<SavedDocsScreen> {
  List<ScannedDoc> docs = [];

  @override
  void initState() {
    super.initState();
    loadDocuments();
  }

  void loadDocuments() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList('docs') ?? [];

    setState(() {
      docs = saved
          .map((docStr) => ScannedDoc.fromJson(jsonDecode(docStr)))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved Documents')),
      body: docs.isEmpty
          ? const Center(child: Text("No documents found "))
          : ListView.builder(
        itemCount: docs.length,
        itemBuilder: (context, index) {
          final doc = docs[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(doc.title),
              subtitle: Text("Date: ${doc.date}\n${doc.text.substring(0, doc.text.length > 50 ? 50 : doc.text.length)}..."),
              isThreeLine: true,
              leading: const Icon(Icons.description),
            ),
          );
        },
      ),
    );
  }
}
