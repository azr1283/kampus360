import 'package:flutter/material.dart';

import '../ortak/ortak_widgetlar.dart';
import '../ortak/tema.dart';
import '../ortak/yardimcilar.dart';
import 'etkinlik_verileri.dart';

// MODÜL B — Etkinlik kartı
// Etkinlikler listesinde ve Kampüs Akışı'nda kullanılan gri kart.
class EtkinlikKarti extends StatelessWidget {
  final Etkinlik etkinlik;
  final void Function() tiklandi; // karta dokununca ne olacağı dışarıdan verilir

  const EtkinlikKarti({super.key, required this.etkinlik, required this.tiklandi});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: tiklandi,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Renkler.gri,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 3)),
          ],
        ),
        // Stack: sağ alttaki + ikonunu kartın üstüne yerleştirmek için
        child: Stack(
          children: [
            Row(
              children: [
                ResimKutusu(
                  ikon: etkinlik.ikon,
                  arkaPlanRengi: etkinlik.renk,
                  ikonRengi: etkinlik.ikonRengi,
                  genislik: 84,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        turkceBuyukHarf(etkinlik.ad),
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${turkceBuyukHarf(tarihYazisi(etkinlik.tarih))} - '
                        '${saatYazisi(etkinlik.tarih)}',
                        style: const TextStyle(fontSize: 11),
                      ),
                      Text('Yer: ${etkinlik.yer}', style: const TextStyle(fontSize: 11)),
                      Text(
                        'Kontenjan: ${kontenjanYazisi(etkinlik)}',
                        style: const TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 24), // + ikonu yazıların üstüne binmesin
              ],
            ),
            const Positioned(
              right: 0,
              bottom: 0,
              child: Icon(Icons.add_circle, size: 26, color: Renkler.siyah),
            ),
          ],
        ),
      ),
    );
  }
}
