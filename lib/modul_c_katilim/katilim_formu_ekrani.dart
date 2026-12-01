import 'package:flutter/material.dart';

import '../modul_b_etkinlikler/etkinlik_verileri.dart';
import '../ortak/kullanici.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/tema.dart';
import '../ortak/yardimcilar.dart';
import 'katilim_verileri.dart';

// EKRAN 7b — KATILIM BİLDİRİM FORMU (Modül C)
// Etkinlik detayındaki "KATILIYORUM" butonu bu ekranı açar.
// Kontenjan kuralına göre öğrenci katılımcı ya da yedek olur.
class KatilimFormuEkrani extends StatefulWidget {
  final Etkinlik etkinlik;

  const KatilimFormuEkrani({super.key, required this.etkinlik});

  @override
  State<KatilimFormuEkrani> createState() => _KatilimFormuEkraniState();
}

class _KatilimFormuEkraniState extends State<KatilimFormuEkrani> {
  final _formAnahtari = GlobalKey<FormState>();
  final _adSoyadKontrolcu = TextEditingController();
  final _ogrenciNoKontrolcu = TextEditingController();
  final _telefonKontrolcu = TextEditingController();

  bool _kurallarOnaylandi = false; // onay kutusu işaretli mi?
  bool _kuralHatasiGoster = false; // işaretlenmeden gönderilirse kırmızı uyarı

  @override
  void dispose() {
    _adSoyadKontrolcu.dispose();
    _ogrenciNoKontrolcu.dispose();
    _telefonKontrolcu.dispose();
    super.dispose();
  }

  void _bildirTiklandi() {
    bool formGecerli = _formAnahtari.currentState!.validate();
    setState(() {
      _kuralHatasiGoster = !_kurallarOnaylandi;
    });
    if (!formGecerli || !_kurallarOnaylandi) return;

    // Kontenjan kuralı katilim_verileri.dart içindeki katilimOlustur fonksiyonunda
    Katilim yeniKatilim = katilimOlustur(
      widget.etkinlik,
      _adSoyadKontrolcu.text.trim(),
      _ogrenciNoKontrolcu.text.trim(),
      _telefonKontrolcu.text.trim(),
      aktifKullanici!.eposta,
    );
    katilimlar.add(yeniKatilim);

    // Sonuca göre uygulama içi bildirim oluştur
    String mesaj;
    if (yeniKatilim.durum == durumKatiliyor) {
      mesaj = 'Katılımın onaylandı';
      bildirimler.insert(
        0,
        Bildirim(
          baslik: mesaj,
          aciklama: '${widget.etkinlik.ad} · ${tarihYazisi(widget.etkinlik.tarih)}',
          zaman: 'şimdi',
          ikon: Icons.event_available,
          tur: 'katilim',
        ),
      );
    } else {
      mesaj = 'Kontenjan dolu, yedek listeye alındın (sıran: ${yeniKatilim.yedekSirasi})';
      bildirimler.insert(
        0,
        Bildirim(
          baslik: 'Yedek listeye alındın',
          aciklama: '${widget.etkinlik.ad} · sıran: ${yeniKatilim.yedekSirasi}',
          zaman: 'şimdi',
          ikon: Icons.groups,
          tur: 'katilim',
        ),
      );
    }

    mesajGoster(context, mesaj);
    Navigator.pop(context); // etkinlik detayına geri dön
  }

  @override
  Widget build(BuildContext context) {
    Etkinlik etkinlik = widget.etkinlik;
    bool dolu = kontenjanDoluMu(etkinlik);
    // Doluluk oranı 0 ile 1 arasında (ilerleme çubuğu için)
    double doluluk = etkinlik.katilimciSayisi / etkinlik.kontenjan;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const GeriButonu(),
              const SizedBox(height: 12),
              Center(
                child: SayfaBasligi(baslik: 'KATILIM BİLDİRİMİ', altBaslik: etkinlik.ad),
              ),
              const SizedBox(height: 16),
              // Etkinlik özeti ve doluluk çubuğu
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Renkler.gri,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BilgiSatiri(
                      ikon: Icons.access_time_filled,
                      yazi: '${tarihYazisi(etkinlik.tarih)}, ${saatYazisi(etkinlik.tarih)}',
                    ),
                    BilgiSatiri(ikon: Icons.location_on, yazi: etkinlik.yer),
                    const SizedBox(height: 6),
                    Text(
                      'Kontenjan: ${kontenjanYazisi(etkinlik)}',
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    LinearProgressIndicator(
                      value: doluluk,
                      minHeight: 8,
                      color: dolu ? Renkler.kirmizi : Renkler.siyah,
                      backgroundColor: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      dolu
                          ? 'Kontenjan dolu: yedek listeye yazılacaksın.'
                          : 'Boş yer: ${etkinlik.kontenjan - etkinlik.katilimciSayisi}',
                      style: TextStyle(
                        fontSize: 11,
                        color: dolu ? Renkler.kirmizi : Renkler.yaziGrisi,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Form(
                  key: _formAnahtari,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FormAlani(
                        etiket: 'Ad Soyad',
                        kontrolcu: _adSoyadKontrolcu,
                        dogrulayici: bosOlamaz,
                      ),
                      FormAlani(
                        etiket: 'Öğrenci No',
                        kontrolcu: _ogrenciNoKontrolcu,
                        klavyeTipi: TextInputType.number,
                        dogrulayici: ogrenciNoKontrol,
                      ),
                      FormAlani(
                        etiket: 'Telefon',
                        ipucu: '05xx xxx xx xx',
                        kontrolcu: _telefonKontrolcu,
                        klavyeTipi: TextInputType.phone,
                        dogrulayici: telefonKontrol,
                      ),
                      // Onay kutusu (Checkbox) ve yanındaki yazı
                      Row(
                        children: [
                          Checkbox(
                            value: _kurallarOnaylandi,
                            onChanged: (yeniDeger) {
                              setState(() {
                                _kurallarOnaylandi = yeniDeger!;
                                if (_kurallarOnaylandi) _kuralHatasiGoster = false;
                              });
                            },
                          ),
                          const Expanded(
                            child: Text(
                              'Katılamazsam yerimi bırakacağımı kabul ediyorum.',
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                      if (_kuralHatasiGoster)
                        const Padding(
                          padding: EdgeInsets.only(left: 12),
                          child: Text(
                            'Devam etmek için kutuyu işaretlemelisin',
                            style: TextStyle(fontSize: 12, color: Renkler.kirmizi),
                          ),
                        ),
                      const SizedBox(height: 20),
                      SiyahButon(
                        yazi: dolu ? 'YEDEK LİSTEYE YAZIL' : 'KATILIMI BİLDİR',
                        tiklandi: _bildirTiklandi,
                      ),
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
