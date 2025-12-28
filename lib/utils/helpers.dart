import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:waktu_kita/utils/constants.dart';

class Helpers {
  // Format tanggal menjadi format Indonesia
  static String formatDate(DateTime dateTime, {bool short = false}) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    // Jika kurang dari 1 menit
    if (difference.inSeconds < 60) {
      return 'Baru saja';
    }
    
    // Jika kurang dari 1 jam
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} menit yang lalu';
    }
    
    // Jika kurang dari 1 hari
    if (difference.inHours < 24) {
      return '${difference.inHours} jam yang lalu';
    }
    
    // Jika kurang dari 1 minggu
    if (difference.inDays < 7) {
      return '${difference.inDays} hari yang lalu';
    }
    
    // Format lengkap
    final format = short ? DateFormat('dd/MM/yy') : DateFormat('EEEE, dd MMMM yyyy', 'id_ID');
    return format.format(dateTime);
  }

  // Validasi email
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    return emailRegex.hasMatch(email);
  }

  // Validasi password
  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  // Potong teks jika terlalu panjang
  static String truncateText(String text, {int maxLength = 100}) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  // Capitalize setiap kata
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text.split(' ').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }

  // Get category name in Indonesian
  static String getCategoryName(String category) {
    return Constants.categoryNames[category.toLowerCase()] ?? capitalize(category);
  }

  // Show snackbar
  static void showSnackbar(BuildContext context, String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(10),
      ),
    );
  }

  // Show loading dialog
  static void showLoadingDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        content: Row(
          children: [
            CircularProgressIndicator(),
            SizedBox(width: 20),
            Text(message),
          ],
        ),
      ),
    );
  }

  // Dismiss loading dialog
  static void dismissLoadingDialog(BuildContext context) {
    Navigator.of(context, rootNavigator: true).pop();
  }

  // Format number with thousands separator
  static String formatNumber(int number) {
    final formatter = NumberFormat('#,###', 'id_ID');
    return formatter.format(number);
  }
}