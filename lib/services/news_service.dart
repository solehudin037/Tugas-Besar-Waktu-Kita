import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class NewsService {
  static const String _apiKey = '15dea668cf0a45b39444cc9bc42526fc';
  static const String _baseUrl = 'newsapi.org';

  Future<List<News>> getTopHeadlines(String category) async {
    try {
      final uri = Uri.https(
        _baseUrl,
        '/v2/top-headlines',
        {
          'country': 'us',
          'category': category,
          'apiKey': _apiKey,
        },
      );

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print('NewsAPI response data:');
        print(data);
        if (data['articles'] == null) {
          print('Tidak ada key "articles" di response!');
          return [];
        }
        List<News> newsList = [];
        for (var article in data['articles']) {
          print('Parsing article:');
          print(article);
          newsList.add(News.fromJson(article));
        }
        print('Total berita yang diparse: ${newsList.length}');
        return newsList;
      } else {
        print('NewsAPI returned non-200: ${response.statusCode}');
        print('Response body: ${response.body}');
        throw Exception('Failed to load news: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching news: $e');
      return [];
    }
  }

  Future<List<News>> searchNews(String query) async {
    try {
      final uri = Uri.https(
        _baseUrl,
        '/v2/everything',
        {
          'q': query,
          'language': 'id',
          'apiKey': _apiKey,
        },
      );

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        List<News> newsList = [];
        
        for (var article in data['articles']) {
          newsList.add(News.fromJson(article));
        }
        
        return newsList;
      } else {
        print('NewsAPI search returned non-200: ${response.statusCode}');
        print('Response body: ${response.body}');
        throw Exception('Failed to search news: ${response.statusCode}');
      }
    } catch (e) {
      print('Error searching news: $e');
      return [];
    }
  }
}