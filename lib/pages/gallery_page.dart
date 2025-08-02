import 'package:flutter/material.dart';
import '../utils/constants.dart';
import 'detail_page.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Galeri Saya',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Main Collection
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'Koleksi Utama',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade800),
              ),
            ),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: AppConstants.galleryItems.map((item) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.collections,
                          color: Colors.blue.shade700,
                        ),
                      ),
                      title: Text(
                        item,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      trailing: Icon(
                        Icons.chevron_right,
                        color: Colors.grey.shade500,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailPage(item: item),
                          ),
                        );
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 24),

            // Additional Collections
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'Koleksi Tambahan',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade800),
              ),
            ),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: const [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: ListTile(
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      leading: Icon(Icons.person_pin, color: Colors.green),
                      title: Text('Proyek Pribadi'),
                      trailing: Icon(Icons.chevron_right, color: Colors.grey),
                    ),
                  ),
                  Divider(height: 1, indent: 72),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: ListTile(
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      leading: Icon(Icons.design_services, color: Colors.purple),
                      title: Text('Inspirasi Desain'),
                      trailing: Icon(Icons.chevron_right, color: Colors.grey),
                    ),
                  ),
                  Divider(height: 1, indent: 72),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: ListTile(
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      leading: Icon(Icons.archive, color: Colors.orange),
                      title: Text('Arsip Dokumentasi'),
                      trailing: Icon(Icons.chevron_right, color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}