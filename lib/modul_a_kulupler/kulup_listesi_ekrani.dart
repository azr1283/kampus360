import 'package:flutter/material.dart';

import '../ortak/ortak_widgetlar.dart';
import '../ortak/tema.dart';
import '../ortak/yardimcilar.dart';
import 'kulup_detay_ekrani.dart';
import 'kulup_verileri.dart';

// EKRAN 3a — KULÜPLER (Modül A)
// Kulüpler aranır ve kategoriye göre filtrelenir. Karta dokununca kulüp detayı açılır.
class KulupListesiEkrani extends StatefulWidget {
  const KulupListesiEkrani({super.key});

  @override
  State<KulupListesiEkrani> createState() => _KulupListesiEkraniState();
}

class _KulupListesiEkraniState extends State<KulupListesiEkrani> {
  String _aramaMetni = '';
  String _seciliKategori = 'TÜMÜ';
  final List<String> _kategoriler = ['TÜMÜ', 'TEKNOLOJİ', 'SANAT', 'SPOR', 'GEZİ'];

  @override
  Widget build(BuildContext context) {
    // Gösterilecek kulüpleri seç: doğrulanmış + kategoriye uygun + aramaya uygun
    List<Kulup> liste = [];
    for (Kulup kulup in kulupler) {
      bool kategoriUygun = _seciliKategori == 'TÜMÜ' ||
          turkceBuyukHarf(kulup.kategori) == _seciliKategori;
      bool aramaUygun = aramayaUyuyorMu(kulup.ad, _aramaMetni);
      if (kulup.dogrulandi && kategoriUygun && aramaUygun) {
        liste.add(kulup);
      }
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SayfaBasligi(baslik: 'KULÜPLER'),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: AramaKutusu(
            ipucu: 'Kulüp ara',
            aramaDegisti: (yeniMetin) => setState(() => _aramaMetni = yeniMetin),
          ),
        ),
        const SizedBox(height: 12),
        // Kategori çipleri: her kategori için bir FiltreCipi oluşturulur
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            for (String kategori in _kategoriler)
              FiltreCipi(
                yazi: kategori,
                secili: kategori == _seciliKategori,
                tiklandi: () => setState(() => _seciliKategori = kategori),
              ),
          ],
        ),
        const SizedBox(height: 16),
        if (liste.isEmpty)
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text('Bu filtrede kulüp yok', textAlign: TextAlign.center),
          ),
        for (Kulup kulup in liste)
          KulupKarti(
            kulup: kulup,
            tiklandi: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => KulupDetayEkrani(kulup: kulup)),
              );
              setState(() {}); // üye sayısı değişmiş olabilir
            },
          ),
      ],
    );
  }
}

// Kulüp listesindeki gri kart
class KulupKarti extends StatelessWidget {
  final Kulup kulup;
  final void Function() tiklandi;

  const KulupKarti({super.key, required this.kulup, required this.tiklandi});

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
        child: Stack(
          children: [
            Row(
              children: [
                ResimKutusu(
                  ikon: kulup.ikon,
                  arkaPlanRengi: kulup.renk,
                  ikonRengi: kulup.ikonRengi,
                  genislik: 90,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        turkceBuyukHarf(kulup.ad),
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 4),
                      Text('Kategori: ${kulup.kategori}', style: const TextStyle(fontSize: 11)),
                      Text('Üye: ${kulup.uyeSayisi}', style: const TextStyle(fontSize: 11)),
                      Text('Toplantı: ${kulup.toplanti}', style: const TextStyle(fontSize: 11)),
                    ],
                  ),
                ),
                const SizedBox(width: 24),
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
