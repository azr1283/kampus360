import 'package:flutter/material.dart';

import '../modul_a_kulupler/kulup_verileri.dart';
import '../ortak/kullanici.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/tema.dart';
import '../ortak/yardimcilar.dart';
import 'duyuru_detay_ekrani.dart';
import 'duyuru_olustur_ekrani.dart';
import 'duyuru_verileri.dart';
import 'kulup_dogrulama_ekrani.dart';
import 'rol_yonetimi_ekrani.dart';

// EKRAN 8 — RESMÎ DUYURULAR / YÖNETİM (Modül D)
// Resmî ve kulüp duyuruları listelenir. Admin; duyuru yayımlar, kulüp doğrular, rol yönetir.
class DuyurularEkrani extends StatefulWidget {
  const DuyurularEkrani({super.key});

  @override
  State<DuyurularEkrani> createState() => _DuyurularEkraniState();
}

class _DuyurularEkraniState extends State<DuyurularEkrani> {
  // Seçili çip: 'RESMİ', 'KULÜP DUYURULARI' veya 'UYGULAMA'
  String _seciliTur = 'RESMİ';

  // Başka bir ekranı açar, geri dönünce bu ekranı yeniler (sayılar güncellensin)
  Future<void> _ekranAc(Widget ekran) async {
    await Navigator.push(context, MaterialPageRoute(builder: (context) => ekran));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    // Seçili çipe göre duyuruları süz
    List<Duyuru> liste = [];
    for (Duyuru duyuru in duyurular) {
      if (duyuruTuru(duyuru) == _seciliTur) liste.add(duyuru);
    }

    // Onay bekleyen kulüp sayısı (Modül A'nın verisi)
    int bekleyenKulupSayisi = 0;
    for (Kulup kulup in kulupler) {
      if (!kulup.dogrulandi) bekleyenKulupSayisi++;
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SayfaBasligi(baslik: 'DUYURULAR'),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            for (String tur in ['RESMİ', 'KULÜP DUYURULARI', 'UYGULAMA'])
              FiltreCipi(
                yazi: tur,
                secili: _seciliTur == tur,
                tiklandi: () => setState(() => _seciliTur = tur),
              ),
          ],
        ),
        const SizedBox(height: 16),
        // Uygulama ile ilgili duyurular kendi başlığıyla ayrı bölümde
        if (_seciliTur == 'UYGULAMA') const BolumBasligi(yazi: 'UYGULAMA DUYURULARI'),
        if (liste.isEmpty)
          const Text('Bu bölümde duyuru yok', style: TextStyle(fontSize: 12)),
        for (Duyuru duyuru in liste) _duyuruKarti(duyuru),
        // YÖNETİM kutusu ve yayımla butonu sadece admin'e görünür
        if (adminMi()) ...[
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Renkler.siyah, width: 1.5),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Row(
                  children: [
                    Expanded(
                      child: Text(
                        'YÖNETİM',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w900),
                      ),
                    ),
                    Text(
                      'sadece yetkililer görür',
                      style: TextStyle(fontSize: 10, color: Renkler.yaziGrisi),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _yonetimSatiri(
                  Icons.verified_user,
                  'Kulüp doğrulama',
                  '$bekleyenKulupSayisi kulüp onay bekliyor',
                  'İNCELE',
                  () => _ekranAc(const KulupDogrulamaEkrani()),
                ),
                const SizedBox(height: 8),
                _yonetimSatiri(
                  Icons.groups,
                  'Rol yönetimi',
                  'Kullanıcılara yönetici rolü ver',
                  'AÇ',
                  () => _ekranAc(const RolYonetimiEkrani()),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: SiyahButon(
              yazi: '+ DUYURU YAYIMLA',
              tiklandi: () => _ekranAc(const DuyuruOlusturEkrani()),
            ),
          ),
        ],
      ],
    );
  }

  // Duyuru listesindeki gri kart
  Widget _duyuruKarti(Duyuru duyuru) {
    return GestureDetector(
      onTap: () => _ekranAc(DuyuruDetayEkrani(duyuru: duyuru)),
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
        child: Row(
          children: [
            ResimKutusu(
              ikon: duyuru.ikon,
              arkaPlanRengi: duyuru.renk,
              ikonRengi: duyuru.ikonRengi,
              genislik: 84,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DurumRozeti(
                    yazi: duyuru.uygulama ? 'UYGULAMA' : (duyuru.resmi ? 'RESMİ' : 'KULÜP'),
                    renk: duyuru.uygulama
                        ? Renkler.yesil
                        : (duyuru.resmi ? Renkler.siyah : Renkler.yaziGrisi),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    turkceBuyukHarf(duyuru.baslik),
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900),
                  ),
                  Text(duyuru.ozet, style: const TextStyle(fontSize: 11)),
                  Text(
                    '${duyuru.birim} · ${duyuru.tarih}',
                    style: const TextStyle(fontSize: 10, color: Renkler.yaziGrisi),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // YÖNETİM kutusundaki satır: ikon + başlık + açıklama + küçük siyah buton
  Widget _yonetimSatiri(
    IconData ikon,
    String baslik,
    String aciklama,
    String butonYazisi,
    void Function() tiklandi,
  ) {
    return GestureDetector(
      onTap: tiklandi,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Renkler.acikGri,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(ikon, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(baslik, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
                  Text(aciklama, style: const TextStyle(fontSize: 11, color: Renkler.yaziGrisi)),
                ],
              ),
            ),
            DurumRozeti(yazi: butonYazisi, renk: Renkler.siyah),
          ],
        ),
      ),
    );
  }
}
