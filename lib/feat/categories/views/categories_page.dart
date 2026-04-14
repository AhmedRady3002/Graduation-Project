import 'package:flutter/material.dart';

class Waste {
  final String name;
  final String assetPath;

  Waste({required this.name, required this.assetPath});
}


class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
    final List<Waste> wastes = [
    Waste(name: 'مخلفات الشعير', assetPath: 'assets/shaeer.jpg'),
    Waste(name: 'مخلفات الذرة', assetPath: 'assets/thra.jpg'),
    Waste(name: 'مخلفات الفول', assetPath: 'assets/foul.jpg'),
    Waste(name: 'مخلفات الكركديه', assetPath: 'assets/karkadeh.jpg'),
    Waste(name: 'مخلفات القمح', assetPath: 'assets/kmeh.jpg'),
    Waste(name: 'مخلفات العدس', assetPath: 'assets/Barley.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('أنواع المخلفات')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: wastes.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            final waste = wastes[index];
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                      child: Image.asset(
                        waste.assetPath,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      waste.name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.green.shade700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}