import 'package:flutter/material.dart';

import '../modul_c_katilim/katilim_verileri.dart';
import '../ortak/kullanici.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/tema.dart';
import '../ortak/yardimcilar.dart';
import 'afis_kaynagi_sec.dart';
import 'etkinlik_verileri.dart';

// EKRAN 5a — ETKİNLİK / GEZİ OLUŞTUR (Modül B)
// Yönetici ad, tarih, saat, yer, kontenjan, açıklama girer, afiş ekler ve yayımlar.
class EtkinlikOlusturEkrani extends StatefulWidget {
  const EtkinlikOlusturEkrani({super.key});

  @override
  State<EtkinlikOlusturEkrani> createState() => _EtkinlikOlusturEkraniState();
}

class _EtkinlikOlusturEkraniState extends State<EtkinlikOlusturEkrani> {
  final _formAnahtari = GlobalKey<FormState>();
  final _adKontrolcu = TextEditingController();
  final _tarihKontrolcu = TextEditingController();
  final _saatKontrolcu = TextEditingController();
  final _yerKontrolcu = TextEditingController();
  final _kontenjanKontrolcu = TextEditingController();
  final _aciklamaKontrolcu = TextEditingController();

  String _tur = 'Etkinlik'; // ETKİNLİK / GEZİ çipleri
  String? _afisKaynagi; // 'Kamera' veya 'Galeri'; seçilmediyse null

  @override
  void dispose() {
    _adKontrolcu.dispose();
    _tarihKontrolcu.dispose();
    _saatKontrolcu.dispose();
    _yerKontrolcu.dispose();
    _kontenjanKontrolcu.dispose();
    _aciklamaKontrolcu.dispose();
    super.dispose();
  }

  // "Afiş ekle" kutusuna dokununca alttan seçim penceresi açılır
  Future<void> _afisEkleTiklandi() async {
    String? secim = await afisKaynagiSec(context); // afis_kaynagi_sec.dart
    if (secim != null) {
      setState(() {
        _afisKaynagi = secim;
      });
    }
  }

  void _yayimlaTiklandi() {
    if (!_formAnahtari.currentState!.validate()) return;

    // Doğrulamadan geçtiği için tarih kesinlikle çevrilebilir (! işareti)
    DateTime tarih = tarihVeSaatiCevir(_tarihKontrolcu.text, _saatKontrolcu.text)!;
    bool gezi = _tur == 'Gezi';

    // Yeni etkinliği listeye ekle
    etkinlikler.add(
      Etkinlik(
        ad: _adKontrolcu.text.trim(),
        tur: _tur,
        tarih: tarih,
        yer: _yerKontrolcu.text.trim(),
        kontenjan: int.parse(_kontenjanKontrolcu.text),
        katilimciSayisi: 0,
        aciklama: _aciklamaKontrolcu.text.trim(),
        duzenleyen: aktifKullanici!.adSoyad,
        ikon: gezi ? Icons.directions_bus : Icons.event,
        renk: gezi ? const Color(0xFFDCEDC8) : const Color(0xFFCFE0FF),
        ikonRengi: Renkler.siyah,
      ),
    );

    // Öğrencilere uygulama içi bildirim (Modül C'nin listesine eklenir)
    bildirimler.insert(
      0,
      Bildirim(
        baslik: gezi ? 'Yeni gezi yayımlandı' : 'Yeni etkinlik yayımlandı',
        aciklama: _adKontrolcu.text.trim(),
        zaman: 'şimdi',
        ikon: Icons.notifications,
        tur: 'genel',
      ),
    );

    mesajGoster(context, '"${_adKontrolcu.text.trim()}" yayımlandı');
    Navigator.pop(context); // listeye geri dön
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const GeriButonu(),
              const SizedBox(height: 12),
              const Center(child: SayfaBasligi(baslik: 'ETKİNLİK OLUŞTUR')),
              const SizedBox(height: 10),
              Center(
                child: Wrap(
                  spacing: 8,
                  children: [
                    FiltreCipi(
                      yazi: 'ETKİNLİK',
                      secili: _tur == 'Etkinlik',
                      tiklandi: () => setState(() => _tur = 'Etkinlik'),
                    ),
                    FiltreCipi(
                      yazi: 'GEZİ',
                      secili: _tur == 'Gezi',
                      tiklandi: () => setState(() => _tur = 'Gezi'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Form(
                  key: _formAnahtari,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Afiş ekle kutusu
                      GestureDetector(
                        onTap: _afisEkleTiklandi,
                        child: Container(
                          width: double.infinity,
                          height: 120,
                          decoration: BoxDecoration(
                            border: Border.all(color: Renkler.siyah, width: 1.5),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Stack(
                            children: [
                              Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      _afisKaynagi == null ? Icons.image : Icons.check_circle,
                                      size: 34,
                                      color: _afisKaynagi == null
                                          ? Renkler.siyah
                                          : Renkler.yesil,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      _afisKaynagi == null
                                          ? 'Afiş ekle'
                                          : 'Afiş seçildi ($_afisKaynagi)',
                                      style: const TextStyle(fontSize: 13),
                                    ),
                                    const Text(
                                      'kameradan ya da galeriden',
                                      style: TextStyle(fontSize: 10, color: Renkler.yaziGrisi),
                                    ),
                                  ],
                                ),
                              ),
                              const Positioned(
                                right: 8,
                                bottom: 8,
                                child: Icon(Icons.add_circle, size: 24),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      FormAlani(
                        etiket: 'Etkinlik Adı',
                        kontrolcu: _adKontrolcu,
                        dogrulayici: bosOlamaz,
                      ),
                      // Tarih ve saat yan yana: Expanded ile alanı ikiye bölüyoruz
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: FormAlani(
                              etiket: 'Tarih',
                              ipucu: 'gg.aa.yyyy',
                              kontrolcu: _tarihKontrolcu,
                              klavyeTipi: TextInputType.datetime,
                              dogrulayici: tarihKontrol,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: FormAlani(
                              etiket: 'Saat',
                              ipucu: 'ss:dd',
                              kontrolcu: _saatKontrolcu,
                              klavyeTipi: TextInputType.datetime,
                              dogrulayici: saatKontrol,
                            ),
                          ),
                        ],
                      ),
                      FormAlani(
                        etiket: 'Yer',
                        kontrolcu: _yerKontrolcu,
                        dogrulayici: bosOlamaz,
                      ),
                      FormAlani(
                        etiket: 'Kontenjan',
                        ipucu: 'Örn. 40',
                        kontrolcu: _kontenjanKontrolcu,
                        klavyeTipi: TextInputType.number,
                        dogrulayici: kontenjanKontrol,
                      ),
                      FormAlani(
                        etiket: 'Açıklama',
                        kontrolcu: _aciklamaKontrolcu,
                        satirSayisi: 3,
                        dogrulayici: bosOlamaz,
                      ),
                      const SizedBox(height: 20),
                      SiyahButon(yazi: 'YAYIMLA', tiklandi: _yayimlaTiklandi),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

