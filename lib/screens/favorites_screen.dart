import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../services/news_service.dart';
import '../services/storage_service.dart';
import '../widgets/news_card.dart';
import '../utils/helpers.dart';
import '../utils/constants.dart';

class FavoritesScreen extends StatefulWidget {
  @override
  _FavoritesScreenState createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<News> _favoriteNews = [];
  bool _isLoading = true;
  final NewsService _newsService = NewsService();

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    try {
      final favoriteUrls = StorageService.getFavoriteNews(); // diasumsikan berisi list url
      final allNews = await _newsService.getTopHeadlines('general');
      final filtered = allNews.where((news) =>
        news.url.isNotEmpty &&
        favoriteUrls.contains(news.url)
      ).toList();
      // Hilangkan duplikat url jika ada
      final uniqueNews = <String, News>{};
      for (var news in filtered) {
        uniqueNews[news.url] = news;
      }
      setState(() {
        _favoriteNews = uniqueNews.values.toList();
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      Helpers.showSnackbar(context, 'Gagal memuat favorit', isError: true);
    }
  }

  Future<void> _removeFavorite(News news) async {
    await StorageService.removeFavoriteNews(news.url);
    setState(() {
      _favoriteNews.removeWhere((item) => item.url == news.url);
    });
    Helpers.showSnackbar(context, 'Dihapus dari favorit');
  }

  void _showRemoveDialog(News news) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Hapus Favorit'),
        content: Text('Hapus berita ini dari daftar favorit?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _removeFavorite(news);
            },
            child: Text(
              'Hapus',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Berita Favorit'),
        backgroundColor: Colors.white,
        elevation: Constants.appBarElevation,
        foregroundColor: Colors.black,
        actions: [
          if (_favoriteNews.isNotEmpty)
            IconButton(
              icon: Icon(Icons.delete_outline),
              onPressed: () {
                _showClearAllDialog();
              },
            ),
        ],
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _favoriteNews.isEmpty
              ? _buildEmptyState()
              : _buildFavoritesList(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.bookmark_border,
            size: 80,
            color: Colors.grey[300],
          ),
          SizedBox(height: 20),
          Text(
            'Belum ada berita favorit',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Simpan berita yang menarik untuk dibaca nanti',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/home');
            },
            child: Text('Jelajahi Berita'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue[900],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFavoritesList() {
    return RefreshIndicator(
      onRefresh: _loadFavorites,
      child: ListView.builder(
        padding: EdgeInsets.all(Constants.defaultPadding),
        itemCount: _favoriteNews.length,
        itemBuilder: (context, index) {
          final news = _favoriteNews[index];
          return Dismissible(
            key: Key(news.id),
            direction: DismissDirection.endToStart,
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: EdgeInsets.only(right: 20),
              child: Icon(Icons.delete, color: Colors.white),
            ),
            confirmDismiss: (direction) async {
              return await showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text('Hapus Favorit'),
                  content: Text('Hapus berita ini dari daftar favorit?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(false),
                      child: Text('Batal'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(true),
                      child: Text(
                        'Hapus',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
            },
            onDismissed: (direction) {
              _removeFavorite(news);
            },
            child: Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: NewsCard(news: news),
            ),
          );
        },
      ),
    );
  }

  void _showClearAllDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Hapus Semua Favorit'),
        content: Text('Hapus semua berita dari daftar favorit?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await StorageService.clearAll();
              setState(() => _favoriteNews.clear());
              Helpers.showSnackbar(context, 'Semua favorit dihapus');
            },
            child: Text(
              'Hapus Semua',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}