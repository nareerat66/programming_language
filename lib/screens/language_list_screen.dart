import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/language_provider.dart';
import './add_edit_language_screen.dart';
import './language_detail_screen.dart';
import './favorites_screen.dart';
import './settings_screen.dart';

class LanguageListScreen extends StatelessWidget {
  static const routeName = '/language-list';
  const LanguageListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Program Languages'),
        backgroundColor: const Color(0xFF6A4747),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.favorite,
                color: const Color.fromARGB(255, 255, 255, 255)),
            onPressed: () {
              Navigator.of(context).pushNamed(FavoritesScreen.routeName);
            },
          ),
          IconButton(
            icon: Icon(Icons.settings, color: Colors.white),
            onPressed: () {
              Navigator.of(context).pushNamed(SettingsScreen.routeName);
            },
          )
        ],
      ), //AppBar
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF6A4747),
              Color(0xFFDBC7C5),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Search by name or creator...',
                  hintStyle: TextStyle(color: Colors.white54),
                  prefixIcon: Icon(Icons.search, color: Colors.white70),
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.1),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.white54),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.white, width: 2),
                  ),
                ),
                onChanged: (value) {
                  // เรียกProviderค้นหา
                  Provider.of<LanguageProvider>(context, listen: false)
                      .searchLanguages(value);
                },
              ),
            ),
            Expanded(
              child: FutureBuilder(
                future: Provider.of<LanguageProvider>(context, listen: false)
                    .fetchAndSetLanguages(),
                builder: (ctx, snapshot) => snapshot.connectionState ==
                        ConnectionState.waiting
                    ? const Center(
                        child: CircularProgressIndicator(
                        color: Colors.white,
                      ))
                    : Consumer<LanguageProvider>(
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.inbox_rounded,
                                size: 80,
                                //หน้า "No languages"
                                color: Colors.white54,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No languages yet, start adding some!',
                                //หน้า "No languages"
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                        builder: (ctx, languageProvider, ch) => languageProvider
                                .languages.isEmpty
                            ? ch!
                            : ListView.builder(
                                itemCount: languageProvider.languages.length,
                                itemBuilder: (ctx, i) {
                                  final language =
                                      languageProvider.languages[i];

                                  // ⭐️ โค้ดที่แก้ไขทั้งหมดอยู่ตรงนี้ ⭐️
                                  return Dismissible(
                                    key: ValueKey(language.id),
                                    direction: DismissDirection.endToStart,
                                    background: Container(
                                      color: Colors.red.withOpacity(0.75), // พื้นหลังสีแดง
                                      alignment: Alignment.centerRight,
                                      padding: const EdgeInsets.only(right: 20),
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 4, horizontal: 8),
                                      child: const Icon(
                                        Icons.delete,
                                        color: Colors.white,
                                        size: 30,
                                      ),
                                    ),
                                    
                                    // 1. ถามก่อนลบ (Are you sure?)
                                    confirmDismiss: (direction) async {
                                      return await showDialog<bool>(
                                        context: context,
                                        builder: (dialogCtx) => AlertDialog(
                                          title: const Text('Are you sure?'),
                                          content: Text(
                                              'Do you want to delete ${language.name}?'),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                          ),
                                          actions: <Widget>[
                                            TextButton(
                                              child: const Text('No'),
                                              onPressed: () {
                                                Navigator.of(dialogCtx)
                                                    .pop(false); // ไม่ลบ
                                              },
                                            ),
                                            ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    const Color.fromARGB(255,
                                                        66, 42, 42),
                                              ),
                                              child: const Text('Yes, Delete'),
                                              onPressed: () {
                                                Navigator.of(dialogCtx)
                                                    .pop(true); // ลบ
                                              },
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                    
                                    // 2. สั่งลบ (ถ้ากดยืนยัน)
                                    onDismissed: (direction) {
                                      Provider.of<LanguageProvider>(context,
                                              listen: false)
                                          .deleteLanguage(language.id);
                                    },
                                    
                                    // 3. Card ที่เป็น child
                                    child: Card(
                                      color: Colors.transparent,
                                      elevation: 0,
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 4, horizontal: 8),
                                      shape: RoundedRectangleBorder(
                                        side: BorderSide(
                                            color: Colors.white.withOpacity(0.5),
                                            width: 1),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: ListTile(
                                        leading: Container(
                                          width: 42,
                                          height: 42,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              //ขอบวงกลม
                                              color: Color.fromARGB(
                                                  255, 253, 255, 228),
                                              width: 2.0,
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(
                                              language.name.substring(0, 1),
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                //ตัวอักษร
                                                color: Color.fromARGB(
                                                    255, 253, 255, 228),
                                                fontSize: 35,
                                                height: 1,
                                              ),
                                            ),
                                          ),
                                        ),
                                        //Title
                                        title: Text(
                                          language.name,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge
                                              ?.copyWith(
                                                color: const Color.fromARGB(
                                                    255, 255, 255, 255),
                                              ),
                                        ),
                                        //Subtitle (แก้ไขแล้ว)
                                        subtitle: Text(
                                          language.creator,
                                          style: const TextStyle(
                                              color: Color.fromARGB(
                                                  179, 255, 255, 255)),
                                          maxLines: 1,
                                          softWrap: false,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        //Trailing (แก้ไขแล้ว)
                                        trailing: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            // ปุ่มหัวใจ
                                            Consumer<LanguageProvider>(
                                              builder: (ctx, provider, _) =>
                                                  IconButton(
                                                icon: Icon(
                                                  language.isFavorite
                                                      ? Icons.favorite
                                                      : Icons.favorite_border,
                                                  color: language.isFavorite
                                                      ? const Color.fromARGB(
                                                          255, 146, 0, 0)
                                                      : Colors.white70,
                                                ),
                                                onPressed: () {
                                                  provider.toggleFavoriteStatus(
                                                      language.id);
                                                },
                                              ),
                                            ),
                                            // ปุ่มแก้ไข
                                            IconButton(
                                              icon: const Icon(Icons.edit,
                                                  color: Color.fromARGB(
                                                      255, 253, 255, 228)),
                                              onPressed: () {
                                                Navigator.of(context)
                                                    .pushNamed(
                                                  AddEditLanguageScreen
                                                      .routeName,
                                                  arguments: language.id,
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                        onTap: () {
                                          Navigator.of(context).pushNamed(
                                            LanguageDetailScreen.routeName,
                                            arguments: language.id,
                                          );
                                        },
                                      ),
                                    ),
                                  );
                                },
                              ),
                      ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).pushNamed(AddEditLanguageScreen.routeName);
        },
        backgroundColor: const Color.fromARGB(255, 237, 233, 232),
        icon: const Icon(Icons.add, color: Color.fromARGB(255, 61, 34, 34)),
        label: const Text(
          'Add New',
          style: TextStyle(
              color: Color.fromARGB(255, 61, 34, 34),
              fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}