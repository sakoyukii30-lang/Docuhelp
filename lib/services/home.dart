import 'package:flutter/material.dart';
import 'package:ui_design/models/services/details.dart';
import 'package:ui_design/services/details.dart';
import 'package:ui_design/services/scanpage.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: const Text('DocuHelp'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Hello Sakshi 👋',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(context,MaterialPageRoute(builder: (context)=>ScanScreen()),);
                },
                icon: const Icon(Icons.camera_alt),
                label: const Text('Scan New Document'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo.shade50,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),
            SizedBox(height: 40,),
            const Text(
              'Your Recent Scans',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            Card(
              child: ListTile(
                title: const Text("Aadhaar Card"),
                subtitle: const Text("Scanned on: 12 June 2025"),
                trailing: const Icon(Icons.visibility),
                onTap: () {
                  // Next: Navigate to result view
                },
              ),
            ),
            Card(
              child: ListTile(
                title: const Text("PAN Card"),
                subtitle: const Text("Scanned on: 15 May 2025"),
                trailing: const Icon(Icons.visibility),
                onTap: () {
                  // Next: Navigate to result view
                },
              ),
            ),
            const SizedBox(height: 40),
            IconButton(
              icon: const Icon(Icons.folder_open),
              tooltip: "Saved Documents",
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SavedDocsScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}