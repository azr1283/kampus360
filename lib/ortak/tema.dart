import 'package:flutter/material.dart';

// ORTAK ÇEKİRDEK — Tema ve renkler
// Figma tasarımındaki siyah-gri renk düzeni burada tek bir yerde tutulur.
// Bir rengi değiştirmek isterseniz sadece bu dosyayı değiştirmeniz yeterli;
// bütün ekranlar renkleri buradan okur.
class Renkler {
  static const Color siyah = Color(0xFF231F20); // butonlar, başlıklar, seçili menü
  static const Color gri = Color(0xFFD9D9D9); // kartlar ve form alanları
  static const Color acikGri = Color(0xFFEFEFEF); // açık zeminler
  static const Color yaziGrisi = Color(0xFF7A7A7A); // açıklama yazıları
  static const Color yesil = Color(0xFF2E7D32); // "kabul edildi", "katılıyorsun"
  static const Color sari = Color(0xFFF2C200); // "beklemede", "yedek"
  static const Color kirmizi = Color(0xFFD32F2F); // hata mesajı ve "vazgeç"
}

// Uygulamanın genel teması. main.dart içindeki MaterialApp bunu kullanır.
ThemeData uygulamaTemasi() {
  return ThemeData(
    useMaterial3: true,
    // Ana renk siyah olsun: imleç, seçim kutusu (checkbox) vb. siyah görünür
    colorScheme: ColorScheme.fromSeed(
      seedColor: Renkler.siyah,
      primary: Renkler.siyah,
    ),
    scaffoldBackgroundColor: Colors.white,
    // Alttan çıkan bilgi mesajları (SnackBar) koyu renkte ve yüzen biçimde
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: Renkler.siyah,
      behavior: SnackBarBehavior.floating,
    ),
  );
}
