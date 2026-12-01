import 'package:flutter/material.dart';

import '../ortak/kullanici.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/tema.dart';
import '../ortak/yardimcilar.dart';
import 'etkinlik_detay_ekrani.dart';
import 'etkinlik_karti.dart';
import 'etkinlik_olustur_ekrani.dart';
import 'etkinlik_verileri.dart';

// EKRAN 6a — ETKİNLİKLER (Modül B)
// Yaklaşan / geçmiş etkinlik ve gezileri listeler. Yönetici + butonuyla yeni etkinlik ekler.
class EtkinlikListesiEkrani extends StatefulWidget {
  const EtkinlikListesiEkrani({super.key});

  @override
  State<EtkinlikListesiEkrani> createState() => _EtkinlikListesiEkraniState();
}

class _EtkinlikListesiEkraniState extends State<EtkinlikListesiEkrani> {
  String _aramaMetni = '';
  bool _yaklasanSecili = true; // true: YAKLAŞAN, false: GEÇMİŞ

  // Sağ alttaki + butonu: Etkinlik Oluştur ekranını açar
  Future<void> _yeniEtkinlikTiklandi() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const EtkinlikOlusturEkrani()),
    );
    setState(() {}); // geri dönünce yeni etkinlik listede görünsün
  }

  @override
  Widget build(BuildContext context) {
    // Seçili sekmeye (yaklaşan/geçmiş) ve aramaya uyan etkinlikleri bul
    List<Etkinlik> liste = [];
    for (Etkinlik etkinlik in etkinlikler) {
      bool yaklasan = yaklasanMi(etkinlik, bugun);
      bool sekmeyeUygun = _yaklasanSecili ? yaklasan : !yaklasan;
      if (sekmeyeUygun && aramayaUyuyorMu(etkinlik.ad, _aramaMetni)) {
        liste.add(etkinlik);
      }
    }
    // Tarihe göre sırala (en yakın tarih en üstte)
    liste.sort((a, b) => a.tarih.compareTo(b.tarih));

    return Scaffold(
      // + butonu sadece yöneticilere görünür (öğrenci için null = buton yok)
      floatingActionButton: yoneticiMi()
          ? FloatingActionButton(
              onPressed: _yeniEtkinlikTiklandi,
              backgroundColor: Renkler.siyah,
              foregroundColor: Colors.white,
              shape: const CircleBorder(),
              child: const Icon(Icons.add, size: 32),
            )
          : null,
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SayfaBasligi(baslik: 'ETKİNLİKLER'),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: AramaKutusu(
              ipucu: 'Etkinlik veya gezi ara',
              aramaDegisti: (yeniMetin) => setState(() => _aramaMetni = yeniMetin),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            children: [
              FiltreCipi(
                yazi: 'YAKLAŞAN',
                secili: _yaklasanSecili,
                tiklandi: () => setState(() => _yaklasanSecili = true),
              ),
              FiltreCipi(
                yazi: 'GEÇMİŞ',
                secili: !_yaklasanSecili,
                tiklandi: () => setState(() => _yaklasanSecili = false),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (liste.isEmpty)
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text('Bu listede etkinlik yok', textAlign: TextAlign.center),
            ),
          for (Etkinlik etkinlik in liste)
            EtkinlikKarti(
              etkinlik: etkinlik,
              tiklandi: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EtkinlikDetayEkrani(etkinlik: etkinlik),
                  ),
                );
                setState(() {});
              },
            ),
          const SizedBox(height: 70), // + butonu son kartın üstünü kapatmasın
        ],
      ),
    );
  }
}
