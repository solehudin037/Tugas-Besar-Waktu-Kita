import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:waktu_kita/models/news_model.dart';
import 'package:waktu_kita/screens/category_news_screen.dart';
import 'package:waktu_kita/screens/favorites_screen.dart';
import 'package:waktu_kita/screens/news_detail_screen.dart';
import 'package:waktu_kita/screens/profile_screen.dart';
import 'package:waktu_kita/screens/search_screen.dart';
import 'package:waktu_kita/services/storage_service.dart';
import 'firebase_options.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'services/auth_service.dart';

// Tambahkan di main() sebelum runApp()
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // Initialize Storage Service
  await StorageService.init();
  
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<AuthService>(create: (_) => AuthService()),
        StreamProvider(
          create: (context) => context.read<AuthService>().userStream,
          initialData: null,
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Waktu Kita',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.white,
            elevation: 0,
            iconTheme: IconThemeData(color: Colors.black),
          ),
        ),
        initialRoute: '/',
        routes: {
  '/': (context) => AuthWrapper(),
  '/login': (context) => LoginScreen(),
  '/register': (context) => RegisterScreen(),
  '/home': (context) => HomeScreen(),
  '/news-detail': (context) => NewsDetailScreen(news: ModalRoute.of(context)!.settings.arguments as News),
  '/favorites': (context) => FavoritesScreen(),
  '/search': (context) => SearchScreen(),
  '/profile': (context) => ProfileScreen(),
  '/category-news': (context) {
    final args = ModalRoute.of(context)!.settings.arguments;
    return CategoryNewsScreen(categoryName: args as String);
  },
},
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final user = Provider.of<User?>(context);
    
    if (user == null) {
      return LoginScreen();
    } else {
      return HomeScreen();
    }
  }
}