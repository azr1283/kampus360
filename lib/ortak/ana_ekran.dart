import 'package:flutter/material.dart';

import '../modul_a_kulupler/kulup_listesi_ekrani.dart';
import '../modul_b_etkinlikler/etkinlik_listesi_ekrani.dart';
import '../modul_c_katilim/bildirimler_ekrani.dart';
import '../modul_c_katilim/katilim_verileri.dart';
import '../modul_d_duyurular/duyurular_ekrani.dart';
import 'kampus_akisi_ekrani.dart';
import 'tema.dart';

// ORTAK ÇEKİRDEK — Alt menülü ana ekran
// Girişten sonra açılır. Alttaki 5 sekmeyle modüllerin ekranları arasında geçilir.
class AnaEkran extends StatefulWidget {
  final int baslangicSekmesi; // girişte role göre seçilen ilk sekme

  const AnaEkran({super.key, this.baslangicSekmesi = 0});

  @override
  State<AnaEkran> createState() => _AnaEkranState();
}

class _AnaEkranState extends State<AnaEkran> {
  late int _seciliSekme; // şu an açık olan sekmenin sırası (0-4)

  @override
  void initState() {
    super.initState();
    _seciliSekme = widget.baslangicSekmesi;
  }

  // Alt menüde bir sekmeye dokunulunca çalışır
  void _sekmeDegistir(int yeniSekme) {
    setState(() {
      _seciliSekme = yeniSekme;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Sekmelerde gösterilecek ekranlar. Sıra, alt menüdeki sırayla aynı.
    List<Widget> sekmeler = [
      KampusAkisiEkrani(sekmeDegistir: _sekmeDegistir), // 0 - Ortak Çekirdek
      const KulupListesiEkrani(), // 1 - Modül A
      const EtkinlikListesiEkrani(), // 2 - Modül B
      BildirimlerEkrani(bildirimDegisti: () => setState(() {})), // 3 - Modül C
      const DuyurularEkrani(), // 4 - Modül D
    ];

    int okunmamis = okunmamisBildirimSayisi();

    return Scaffold(
      body: SafeArea(child: sekmeler[_seciliSekme]),
      bottomNavigationBar: Container(
        // Tasarımdaki gibi menünün üstünde ince gri çizgi
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Renkler.gri)),
        ),
        child: BottomNavigationBar(
          currentIndex: _seciliSekme,
          onTap: _sekmeDegistir,
          type: BottomNavigationBarType.fixed, // 5 sekmenin hepsi yazılı görünsün
          backgroundColor: Colors.white,
          elevation: 0,
          selectedItemColor: Renkler.siyah,
          unselectedItemColor: Renkler.yaziGrisi,
          selectedFontSize: 11,
          unselectedFontSize: 11,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
          items: [
            const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Akış'),
            const BottomNavigationBarItem(icon: Icon(Icons.groups), label: 'Kulüpler'),
            const BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month),
              label: 'Etkinlikler',
            ),
            BottomNavigationBarItem(
              // Okunmamış bildirim varsa zilin üstünde sayı rozeti görünür
              icon: Badge(
                isLabelVisible: okunmamis > 0,
                label: Text('$okunmamis'),
                child: const Icon(Icons.notifications),
              ),
              label: 'Bildirimler',
            ),
            const BottomNavigationBarItem(icon: Icon(Icons.campaign), label: 'Duyurular'),
          ],
        ),
      ),
    );
  }
}
