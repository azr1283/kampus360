import 'package:flutter/material.dart';

import '../modul_b_etkinlikler/etkinlik_detay_ekrani.dart';
import '../modul_b_etkinlikler/etkinlik_karti.dart';
import '../modul_b_etkinlikler/etkinlik_verileri.dart';
import '../modul_d_duyurular/duyuru_detay_ekrani.dart';
import '../modul_d_duyurular/duyuru_verileri.dart';
import 'giris_ekrani.dart';
import 'kullanici.dart';
import 'ortak_widgetlar.dart';
import 'yardimcilar.dart';

// EKRAN 2 — KAMPÜS AKIŞI / ANA SAYFA (Ortak Çekirdek)
// Resmî duyuruyu ve yaklaşan etkinlikleri tek akışta gösterir.
class KampusAkisiEkrani extends StatefulWidget {
  // "tümü" yazısına basınca Etkinlikler sekmesini açmak için ana ekrandan gelen fonksiyon
  final void Function(int) sekmeDegistir;

  const KampusAkisiEkrani({super.key, required this.sekmeDegistir});

  @override
  State<KampusAkisiEkrani> createState() => _KampusAkisiEkraniState();
}

class _KampusAkisiEkraniState extends State<KampusAkisiEkrani> {
  String _aramaMetni = ''; // arama kutusuna yazılan metin

  // Çıkış: aktif kullanıcıyı sil ve giriş ekranına dön
  void _cikisYap() {
    aktifKullanici = null;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const GirisEkrani()),
      (route) => false, // önceki bütün ekranları kapat
    );
  }

  @override
  Widget build(BuildContext context) {
    // Akışta gösterilecek resmî duyuru: listedeki ilk resmî duyuru
    Duyuru resmiDuyuru = duyurular.firstWhere((duyuru) => duyuru.resmi);

    // Yaklaşan ve aramaya uyan etkinliklerden ilk 3 tanesi
    List<Etkinlik> yaklasanlar = [];
    for (Etkinlik etkinlik in etkinlikler) {
      if (yaklasanMi(etkinlik, bugun) && aramayaUyuyorMu(etkinlik.ad, _aramaMetni)) {
        yaklasanlar.add(etkinlik);
      }
    }
    if (yaklasanlar.length > 3) {
      yaklasanlar = yaklasanlar.sublist(0, 3);
    }

    // ListView: içerik ekrana sığmazsa aşağı kaydırılabilir
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // Başlık ortada, çıkış butonu sağda
        Stack(
          alignment: Alignment.center,
          children: [
            const SayfaBasligi(baslik: 'KAMPÜS AKIŞI'),
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                onPressed: _cikisYap,
                icon: const Icon(Icons.logout, size: 22),
                tooltip: 'Çıkış yap',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: AramaKutusu(
            ipucu: 'Etkinlik, kulüp, duyuru ara',
            aramaDegisti: (yeniMetin) {
              setState(() {
                _aramaMetni = yeniMetin; // ekran yeni metne göre yeniden çizilir
              });
            },
          ),
        ),
        const SizedBox(height: 20),
        // Siyah resmî duyuru kartı (dokununca duyuru detayı açılır — Modül D)
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DuyuruDetayEkrani(duyuru: resmiDuyuru),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF231F20),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: const Color(0xFF3A3536),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.campaign, color: Colors.white, size: 32),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'RESMÎ DUYURU',
                        style: TextStyle(color: Colors.white60, fontSize: 9),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        turkceBuyukHarf(resmiDuyuru.baslik),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        turkceBuyukHarf(resmiDuyuru.ozet),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        resmiDuyuru.birim,
                        style: const TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        BolumBasligi(
          yazi: 'YAKLAŞAN ETKİNLİKLER',
          sagYazi: 'tümü',
          sagaTiklandi: () => widget.sekmeDegistir(2), // 2 = Etkinlikler sekmesi
        ),
        if (yaklasanlar.isEmpty)
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text('Aramana uygun etkinlik bulunamadı', textAlign: TextAlign.center),
          ),
        // Her yaklaşan etkinlik için bir kart (kart tasarımı Modül B'den gelir)
        for (Etkinlik etkinlik in yaklasanlar)
          EtkinlikKarti(
            etkinlik: etkinlik,
            tiklandi: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EtkinlikDetayEkrani(etkinlik: etkinlik),
                ),
              );
              setState(() {}); // dönünce kontenjan sayıları güncellensin
            },
          ),
      ],
    );
  }
}
