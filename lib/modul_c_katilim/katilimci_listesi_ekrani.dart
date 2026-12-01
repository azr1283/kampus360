import 'package:flutter/material.dart';

import '../modul_b_etkinlikler/etkinlik_verileri.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/tema.dart';
import 'katilim_verileri.dart';

// EKRAN 7c — KATILIMCI LİSTESİ (Modül C, yönetici)
// Yönetici bir etkinliğin doluluğunu, katılım bildirenleri ve yedek listeyi görür.
// Bu ekranda değişen bir şey olmadığı için StatelessWidget yeterli.
class KatilimciListesiEkrani extends StatelessWidget {
  final Etkinlik etkinlik;

  const KatilimciListesiEkrani({super.key, required this.etkinlik});

  @override
  Widget build(BuildContext context) {
    // Katılımları ikiye ayır: katılanlar ve yedekler
    List<Katilim> katilanlar = [];
    List<Katilim> yedekler = [];
    for (Katilim katilim in katilimlar) {
      if (katilim.etkinlik != etkinlik) continue; // başka etkinliğin kaydıysa atla
      if (katilim.durum == durumKatiliyor) {
        katilanlar.add(katilim);
      } else {
        yedekler.add(katilim);
      }
    }
    // Yedekleri sıra numarasına göre diz
    yedekler.sort((a, b) => a.yedekSirasi.compareTo(b.yedekSirasi));

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const GeriButonu(),
              const SizedBox(height: 12),
              Center(child: SayfaBasligi(baslik: 'KATILIMCILAR', altBaslik: etkinlik.ad)),
              const SizedBox(height: 16),
              // Doluluk kartı
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Renkler.gri,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('DOLULUK', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
                    Text(
                      '${etkinlik.katilimciSayisi} / ${etkinlik.kontenjan}',
                      style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 6),
                    LinearProgressIndicator(
                      value: etkinlik.katilimciSayisi / etkinlik.kontenjan,
                      minHeight: 8,
                      color: Renkler.siyah,
                      backgroundColor: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Yedek listede ${yedekler.length} kişi var',
                      style: const TextStyle(fontSize: 11, color: Renkler.yaziGrisi),
                    ),
                  ],
                ),
              ),
              BolumBasligi(yazi: 'UYGULAMADAN KATILIM BİLDİRENLER (${katilanlar.length})'),
              if (katilanlar.isEmpty)
                const Text('Henüz katılım bildiren yok', style: TextStyle(fontSize: 12)),
              for (Katilim katilim in katilanlar)
                _kisiSatiri(katilim.adSoyad, 'No: ${katilim.ogrenciNo}', 'KATILIYOR', Renkler.yesil),
              BolumBasligi(yazi: 'YEDEK LİSTESİ (${yedekler.length})'),
              if (yedekler.isEmpty)
                const Text('Yedek listesi boş', style: TextStyle(fontSize: 12)),
              for (Katilim katilim in yedekler)
                _kisiSatiri(
                  '${katilim.yedekSirasi}. ${katilim.adSoyad}',
                  'No: ${katilim.ogrenciNo}',
                  'YEDEK',
                  Renkler.sari,
                ),
            ],
          ),
        ),
      ),
    );
  }

  // Listede bir kişi satırı: avatar + isim + numara + durum rozeti
  Widget _kisiSatiri(String isim, String altYazi, String durum, Color renk) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 18,
            backgroundColor: Renkler.gri,
            child: Icon(Icons.person, color: Renkler.siyah),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(isim, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                Text(altYazi, style: const TextStyle(fontSize: 11, color: Renkler.yaziGrisi)),
              ],
            ),
          ),
          DurumRozeti(yazi: durum, renk: renk),
        ],
      ),
    );
  }
}
