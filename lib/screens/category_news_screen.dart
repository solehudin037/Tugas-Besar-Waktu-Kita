import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../services/news_service.dart';
import '../widgets/news_card.dart';

// Mapping nama kategori lokal ke kategori NewsAPI
 mapCategoryToApi(String local) {
  switch (local.toLowerCase()) {
    case 'nasional':
      return 'general';
    case 'global':
      return 'general'; // NewsAPI tidak punya global, pakai general
    case 'ekonomi':
      return 'business';
    case 'teknologi':
      return 'technology';
    case 'politik':
      return 'general'; // Tidak ada kategori politik di NewsAPI
    case 'olahraga':
      return 'sports';
    case 'hiburan':
      return 'entertainment';
    case 'kesehatan':
      return 'health';
    default:
      return 'general';
  }
}

class CategoryNewsScreen extends StatelessWidget {
  final String categoryName;
  const CategoryNewsScreen({Key? key, required this.categoryName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final apiCategory = mapCategoryToApi(categoryName);
    return Scaffold(
      appBar: AppBar(
        title: Text('Berita $categoryName'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: FutureBuilder<List<News>>(
        future: NewsService().getTopHeadlines(apiCategory),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Gagal memuat berita'));
          }
          final newsList = snapshot.data ?? [];
          if (newsList.isEmpty) {
            return Center(child: Text('Tidak ada berita untuk kategori ini.'));
          }
          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: newsList.length,
            itemBuilder: (context, index) {
              return NewsCard(news: newsList[index]);
            },
          );
        },
      ),
    );
  }
}
