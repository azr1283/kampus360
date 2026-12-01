import 'package:flutter/material.dart';

import '../modul_a_kulupler/kulup_verileri.dart';
import '../modul_b_etkinlikler/etkinlik_detay_ekrani.dart';
import '../ortak/kullanici.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/tema.dart';
import '../ortak/yardimcilar.dart';
import 'katilim_verileri.dart';

// EKRAN 7 — BİLDİRİMLER / KATILIM VE BİLDİRİMLER (Modül C)
// Öğrencinin katılım durumu (katılıyor / yedek) ve uygulama içi bildirimler.
class BildirimlerEkrani extends StatefulWidget {
  // Bildirim okununca alt menüdeki sayı rozetini güncellemek için ana ekrana haber verir
  final void Function() bildirimDegisti;

  const BildirimlerEkrani({super.key, required this.bildirimDegisti});

  @override
  State<BildirimlerEkrani> createState() => _BildirimlerEkraniState();
}

class _BildirimlerEkraniState extends State<BildirimlerEkrani> {
  String _seciliFiltre = 'TÜMÜ'; // TÜMÜ, KATILIMLARIM veya BAŞVURULAR

  // "tümünü okundu say" yazısına basılınca
  void _tumunuOkunduSay() {
    setState(() {
      for (Bildirim bildirim in bildirimler) {
        bildirim.okundu = true;
      }
    });
    widget.bildirimDegisti();
  }

  // Tek bir bildirime dokununca okundu olarak işaretle
  void _bildirimeTiklandi(Bildirim bildirim) {
    setState(() {
      bildirim.okundu = true;
    });
    widget.bildirimDegisti();
  }

  @override
  Widget build(BuildContext context) {
    String eposta = aktifKullanici!.eposta;

    // Giriş yapan kullanıcının katılımları
    List<Katilim> katilimlarim = [];
    for (Katilim katilim in katilimlar) {
      if (katilim.eposta == eposta) katilimlarim.add(katilim);
    }

    // Giriş yapan kullanıcının başvuruları (Modül A'nın verisi)
    List<Basvuru> basvurularim = [];
    for (Basvuru basvuru in basvurular) {
      if (basvuru.basvuranEposta == eposta) basvurularim.add(basvuru);
    }

    // Seçili filtreye uyan bildirimler
    List<Bildirim> gosterilecekler = [];
    for (Bildirim bildirim in bildirimler) {
      if (_seciliFiltre == 'TÜMÜ' ||
          (_seciliFiltre == 'KATILIMLARIM' && bildirim.tur == 'katilim') ||
          (_seciliFiltre == 'BAŞVURULAR' && bildirim.tur == 'basvuru')) {
        gosterilecekler.add(bildirim);
      }
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SayfaBasligi(baslik: 'BİLDİRİMLER'),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            for (String filtre in ['TÜMÜ', 'KATILIMLARIM', 'BAŞVURULAR'])
              FiltreCipi(
                yazi: filtre,
                secili: _seciliFiltre == filtre,
                tiklandi: () => setState(() => _seciliFiltre = filtre),
              ),
          ],
        ),
        // KATILIMLARIM bölümü (BAŞVURULAR filtresinde gizlenir)
        if (_seciliFiltre != 'BAŞVURULAR') ...[
          const BolumBasligi(yazi: 'KATILIMLARIM'),
          if (katilimlarim.isEmpty)
            const Text('Henüz bir etkinliğe katılım bildirmedin', style: TextStyle(fontSize: 12)),
          for (Katilim katilim in katilimlarim) _katilimKarti(katilim),
        ],
        // BAŞVURULARIM bölümü (sadece BAŞVURULAR filtresinde)
        if (_seciliFiltre == 'BAŞVURULAR') ...[
          const BolumBasligi(yazi: 'BAŞVURULARIM'),
          for (Basvuru basvuru in basvurularim)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      basvuru.kulupAdi,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                    ),
                  ),
                  DurumRozeti(yazi: basvuru.durum, renk: durumRengi(basvuru.durum)),
                ],
              ),
            ),
        ],
        BolumBasligi(
          yazi: 'SON BİLDİRİMLER',
          sagYazi: 'tümünü okundu say',
          sagaTiklandi: _tumunuOkunduSay,
        ),
        for (Bildirim bildirim in gosterilecekler) _bildirimSatiri(bildirim),
      ],
    );
  }

  // KATILIMLARIM bölümündeki gri kart
  Widget _katilimKarti(Katilim katilim) {
    bool katiliyor = katilim.durum == durumKatiliyor;
    return GestureDetector(
      // Karta dokununca etkinliğin detay sayfası açılır (Modül B)
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => EtkinlikDetayEkrani(etkinlik: katilim.etkinlik),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Renkler.gri,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            ResimKutusu(
              ikon: katilim.etkinlik.ikon,
              arkaPlanRengi: katilim.etkinlik.renk,
              ikonRengi: katilim.etkinlik.ikonRengi,
              genislik: 50,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    turkceBuyukHarf(katilim.etkinlik.ad),
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900),
                  ),
                  Text(
                    '${katilim.etkinlik.tarih.day} ${aylar[katilim.etkinlik.tarih.month - 1]}'
                    ' · ${saatYazisi(katilim.etkinlik.tarih)}',
                    style: const TextStyle(fontSize: 11, color: Renkler.yaziGrisi),
                  ),
                ],
              ),
            ),
            DurumRozeti(
              yazi: katiliyor ? 'KATILIYORSUN' : 'YEDEK ${katilim.yedekSirasi}. SIRA',
              renk: katiliyor ? Renkler.yesil : Renkler.sari,
            ),
          ],
        ),
      ),
    );
  }

  // SON BİLDİRİMLER listesindeki tek satır
  Widget _bildirimSatiri(Bildirim bildirim) {
    return InkWell(
      onTap: () => _bildirimeTiklandi(bildirim),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Renkler.gri)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: Renkler.gri,
              child: Icon(bildirim.ikon, size: 20, color: Renkler.siyah),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    bildirim.baslik,
                    style: TextStyle(
                      fontSize: 13,
                      // Okunmamış bildirim kalın yazılır
                      fontWeight: bildirim.okundu ? FontWeight.w500 : FontWeight.w900,
                    ),
                  ),
                  Text(
                    bildirim.aciklama,
                    style: const TextStyle(fontSize: 11, color: Renkler.yaziGrisi),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(bildirim.zaman, style: const TextStyle(fontSize: 11, color: Renkler.yaziGrisi)),
                // Okunmamışsa küçük siyah nokta
                if (!bildirim.okundu)
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Renkler.siyah,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
