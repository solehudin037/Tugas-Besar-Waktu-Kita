import 'package:flutter/material.dart';
import '../widgets/category_card.dart';

class CategoryScreen extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {'name': 'Nasional', 'icon': Icons.flag, 'color': Colors.red},
    {'name': 'Global', 'icon': Icons.public, 'color': Colors.blue},
    {'name': 'Ekonomi', 'icon': Icons.attach_money, 'color': Colors.green},
    {'name': 'Teknologi', 'icon': Icons.computer, 'color': Colors.purple},
    {'name': 'Politik', 'icon': Icons.people, 'color': Colors.orange},
    {'name': 'Olahraga', 'icon': Icons.sports_soccer, 'color': Colors.teal},
    {'name': 'Hiburan', 'icon': Icons.movie, 'color': Colors.pink},
    {'name': 'Kesehatan', 'icon': Icons.medical_services, 'color': Colors.lightBlue},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kategori Berita'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.2,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return CategoryCard(
            categoryName: categories[index]['name'],
            icon: categories[index]['icon'],
            color: categories[index]['color'],
           onTap: () {
  Navigator.pushNamed(
    context,
    '/category-news',
    arguments: categories[index]['name'],
  );
},
          );
        },
      ),
    );
  }
}