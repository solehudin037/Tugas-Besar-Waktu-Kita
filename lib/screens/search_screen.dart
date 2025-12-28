import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../services/news_service.dart';
import '../widgets/news_card.dart';
import '../utils/helpers.dart';
import '../utils/constants.dart';

class SearchScreen extends StatefulWidget {
  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final NewsService _newsService = NewsService();
  List<News> _searchResults = [];
  List<String> _searchHistory = [];
  bool _isSearching = false;
  bool _hasSearched = false;

  @override
  void initState() {
    super.initState();
    _loadSearchHistory();
  }

  void _loadSearchHistory() {
    // Load from storage
    _searchHistory = ['Teknologi', 'Politik', 'Ekonomi', 'Olahraga'];
  }

  void _addToHistory(String query) {
    if (!_searchHistory.contains(query)) {
      setState(() {
        _searchHistory.insert(0, query);
        if (_searchHistory.length > 10) {
          _searchHistory.removeLast();
        }
      });
    }
  }

  void _clearHistory() {
    setState(() => _searchHistory.clear());
  }

  void _searchNews(String query) async {
    if (query.isEmpty) {
      setState(() {
        _searchResults = [];
        _hasSearched = false;
      });
      return;
    }

    setState(() {
      _isSearching = true;
      _hasSearched = true;
    });

    _addToHistory(query);

    try {
      final results = await _newsService.searchNews(query);
      setState(() {
        _searchResults = results;
        _isSearching = false;
      });
    } catch (e) {
      setState(() => _isSearching = false);
      Helpers.showSnackbar(context, 'Gagal melakukan pencarian', isError: true);
    }
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _searchResults = [];
      _hasSearched = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _buildSearchField(),
        backgroundColor: Colors.white,
        elevation: Constants.appBarElevation,
        automaticallyImplyLeading: false,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      autofocus: true,
      decoration: InputDecoration(
        hintText: 'Cari berita...',
        border: InputBorder.none,
        prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
        suffixIcon: _searchController.text.isNotEmpty
            ? IconButton(
                icon: Icon(Icons.clear, color: Colors.grey[600]),
                onPressed: _clearSearch,
              )
            : null,
        contentPadding: EdgeInsets.symmetric(vertical: 12),
      ),
      onChanged: (value) {
        if (value.isEmpty) {
          setState(() {
            _searchResults = [];
            _hasSearched = false;
          });
        }
      },
      onSubmitted: _searchNews,
    );
  }

  Widget _buildBody() {
    if (_isSearching) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text('Mencari berita...'),
          ],
        ),
      );
    }

    if (!_hasSearched) {
      return _buildSearchSuggestions();
    }

    if (_searchResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 80,
              color: Colors.grey[300],
            ),
            SizedBox(height: 20),
            Text(
              'Tidak ada hasil ditemukan',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Coba kata kunci lain',
              style: TextStyle(color: Colors.grey[500]),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                _searchController.clear();
                setState(() => _hasSearched = false);
              },
              child: Text('Cari Lagi'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[900],
              ),
            ),
          ],
        ),
      );
    }

    return _buildSearchResults();
  }
Widget _buildSearchSuggestions() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Recent Searches
      if (_searchHistory.isNotEmpty) ...[
        Padding(
          padding: EdgeInsets.all(Constants.defaultPadding),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Pencarian Terakhir',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[700],
                ),
              ),
              TextButton(
                onPressed: _clearHistory,
                child: Text(
                  'Hapus',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.red,
                  ),
                ),
              ),
            ],
          ),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _searchHistory.map((query) {
            return ActionChip(
              label: Text(query),
              onPressed: () {
                _searchController.text = query;
                _searchNews(query);
              },
              backgroundColor: Colors.blue[50],
              labelStyle: TextStyle(color: Colors.blue[900]),
            );
          }).toList(),
        ),
        SizedBox(height: 24),
      ],
      
      // Popular Searches
      Padding(
        padding: EdgeInsets.all(Constants.defaultPadding),
        child: Text(
          'Pencarian Populer',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.grey[700],
          ),
        ),
      ),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          'Pemilu 2024',
          'Harga BBM',
          'Tech Summit',
          'Piala Dunia',
          'Inflasi',
          'Startup',
        ].map((query) {
          return ActionChip(
            label: Text(query),
            onPressed: () {
              _searchController.text = query;
              _searchNews(query);
            },
            backgroundColor: Colors.grey[100],
            labelStyle: TextStyle(color: Colors.grey[800]),
          );
        }).toList(),
      ),
      
      // Categories
      Padding(
        padding: EdgeInsets.all(Constants.defaultPadding),
        child: Text(
          'Kategori Berita',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.grey[700],
          ),
        ),
      ),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: Constants.defaultPadding),
        child: Row(
          children: Constants.categories.map((category) {
            return Padding(
              padding: EdgeInsets.only(right: 12),
              child: Card(
                child: InkWell(
                  onTap: () {
                    _searchController.text = Helpers.getCategoryName(category);
                    _searchNews(category);
                  },
                  borderRadius: BorderRadius.circular(Constants.cardBorderRadius),
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Icon(
                          _getCategoryIcon(category),
                          size: 30,
                          color: Colors.blue[900],
                        ),
                        SizedBox(height: 8),
                        Text(
                          Helpers.getCategoryName(category),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    ],
  );
}

  Widget _buildSearchResults() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.all(Constants.defaultPadding),
          child: Text(
            '${_searchResults.length} hasil ditemukan untuk "${_searchController.text}"',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: Constants.defaultPadding),
            itemCount: _searchResults.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: NewsCard(news: _searchResults[index]),
              );
            },
          ),
        ),
      ],
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'nasional':
        return Icons.flag;
      case 'global':
        return Icons.public;
      case 'ekonomi':
        return Icons.attach_money;
      case 'teknologi':
        return Icons.computer;
      case 'politik':
        return Icons.people;
      case 'olahraga':
        return Icons.sports_soccer;
      case 'hiburan':
        return Icons.movie;
      case 'kesehatan':
        return Icons.medical_services;
      default:
        return Icons.category;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}