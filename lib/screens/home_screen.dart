import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import 'product_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MyShop Mini')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Kategori', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            // Use Wrap so layout tetap rapi di layar kecil
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: categories.map((cat) {
                return SizedBox(
                  width: MediaQuery.of(context).size.width / 3 - 16, // 3 kolom
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).pushNamed(
                        ProductListScreen.routeName,
                        arguments: {'categoryId': cat.id, 'categoryName': cat.name},
                      );
                    },
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(cat.icon, size: 36),
                            const SizedBox(height: 8),
                            Text(cat.name),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            )
          ],
        ),
      ),
    );
  }
}
