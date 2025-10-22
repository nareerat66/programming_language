// สร้างไฟล์ใหม่ screens/settings_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';

class SettingsScreen extends StatelessWidget {
  static const routeName = '/settings';
  const SettingsScreen({super.key});

  // Helper function to show confirmation dialog
  Future<void> _confirmClearData(BuildContext context) async {
    return showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Are you sure?'),
        content: const Text('This will delete all language data permanently. This action cannot be undone.'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        actions: <Widget>[
          TextButton(
            child: const Text('No'),
            onPressed: () {
              Navigator.of(dialogCtx).pop();
            },
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 133, 50, 50),
            ),
            child: const Text('Yes, Delete All'),
            onPressed: () {
              Navigator.of(dialogCtx).pop();
              Provider.of<LanguageProvider>(context, listen: false)
                  .clearAllLanguages();
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: const Color(0xFF6A4747),
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A4747), Color(0xFFDBC7C5)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withOpacity(0.5)),
              ),
              child: ListTile(
                leading: Icon(Icons.info_outline, color: Colors.white70),
                title: Text('About App', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                subtitle: Text('Version 1.0.0', style: TextStyle(color: Colors.white70)),
                onTap: () {
                  showAboutDialog(
                    context: context,
                    applicationName: 'Program Languages',
                    applicationVersion: '1.0.0',
                    children: [Text('A simple app to track programming languages.')]
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withOpacity(0.5)),
              ),
              child: ListTile(
                leading: Icon(Icons.delete_forever, color: const Color.fromARGB(255, 147, 0, 0)),
                title: Text('Clear All Data', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                subtitle: Text('Delete all saved languages', style: TextStyle(color: Colors.white70)),
                onTap: () {
                  _confirmClearData(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}