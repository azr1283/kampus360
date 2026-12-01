import 'package:flutter/material.dart';

import '../ortak/ortak_widgetlar.dart';
import '../ortak/tema.dart';
import '../ortak/yardimcilar.dart';
import 'duyuru_verileri.dart';

// EKRAN 8b — DUYURU DETAYI (Modül D)
// Bir duyurunun tam metni, yayımlayan birim ve tarihi gösterilir.
class DuyuruDetayEkrani extends StatelessWidget {
  final Duyuru duyuru;

  const DuyuruDetayEkrani({super.key, required this.duyuru});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DetayBasligi(
              ikon: duyuru.ikon,
              arkaPlanRengi: duyuru.renk,
              ikonRengi: duyuru.ikonRengi,
              baslik: turkceBuyukHarf(duyuru.baslik),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DurumRozeti(
                    yazi: duyuru.uygulama
                        ? 'UYGULAMA DUYURUSU'
                        : (duyuru.resmi ? 'RESMİ DUYURU' : 'KULÜP DUYURUSU'),
                    renk: duyuru.uygulama
                        ? Renkler.yesil
                        : (duyuru.resmi ? Renkler.siyah : Renkler.yaziGrisi),
                  ),
                  const SizedBox(height: 10),
                  BilgiSatiri(ikon: Icons.apartment, yazi: turkceBuyukHarf(duyuru.birim)),
                  BilgiSatiri(ikon: Icons.calendar_month, yazi: turkceBuyukHarf(duyuru.tarih)),
                  BilgiSatiri(ikon: Icons.info, yazi: duyuru.ozet),
                  const SizedBox(height: 12),
                  Text(duyuru.metin, style: const TextStyle(fontSize: 14, height: 1.5)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
