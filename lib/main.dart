import 'package:flutter/material.dart';

import 'ortak/giris_ekrani.dart';
import 'ortak/tema.dart';

// Uygulamanın başlangıç noktası. Flutter önce main() fonksiyonunu çalıştırır.
void main() {
  runApp(const Kampus360Uygulamasi());
}

// Uygulamanın en dış widget'ı. Tema ve ilk açılacak ekran burada belirlenir.
class Kampus360Uygulamasi extends StatelessWidget {
  const Kampus360Uygulamasi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kampüs360',
      debugShowCheckedModeBanner: false, // sağ üstteki "DEBUG" yazısını gizler
      theme: uygulamaTemasi(), // ortak/tema.dart içindeki tema
      home: const GirisEkrani(), // uygulama giriş ekranıyla açılır
    );
  }
}
