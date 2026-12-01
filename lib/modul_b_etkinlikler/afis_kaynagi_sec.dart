import 'package:flutter/material.dart';

import '../ortak/tema.dart';

// EKRAN 5b — AFİŞ KAYNAĞI SEÇ (Modül B)
// Etkinlik Oluştur ekranında alttan açılan pencere (bottom sheet).
// Kullanıcının seçimini ('Kamera' veya 'Galeri') geri döndürür; vazgeçerse null döner.
// Not: Gerçek kamera/galeri erişimi 3. ara raporda eklenecek. Şimdilik seçim kaydedilir.
Future<String?> afisKaynagiSec(BuildContext context) {
  return showModalBottomSheet<String>(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min, // pencere içeriği kadar yüksek olsun
          children: [
            // Üstteki küçük gri tutamaç çizgisi
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Renkler.gri,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'AFİŞ KAYNAĞINI SEÇ',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 18),
            _secenek(context, Icons.photo_camera, 'Kamerayla çek', 'Kamera'),
            const SizedBox(height: 10),
            _secenek(context, Icons.photo, 'Galeriden seç', 'Galeri'),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () => Navigator.pop(context), // hiçbir şey döndürmeden kapat
              child: const Text(
                'VAZGEÇ',
                style: TextStyle(color: Renkler.kirmizi, fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
      );
    },
  );
}

// Penceredeki gri oval seçenek satırı
Widget _secenek(BuildContext context, IconData ikon, String yazi, String deger) {
  return GestureDetector(
    // Pencereyi kapatırken seçilen değeri geri gönder
    onTap: () => Navigator.pop(context, deger),
    child: Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: Renkler.acikGri,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Icon(ikon, size: 22),
          const SizedBox(width: 14),
          Text(yazi, style: const TextStyle(fontSize: 14)),
        ],
      ),
    ),
  );
}
