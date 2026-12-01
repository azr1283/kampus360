import 'package:flutter/material.dart';

import '../modul_b_etkinlikler/etkinlik_verileri.dart';
import '../modul_c_katilim/katilim_verileri.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/yardimcilar.dart';
import 'duyuru_verileri.dart';

// EKRAN 8c — DUYURU YAYIMLA (Modül D)
// Yetkili; başlık, kısa açıklama, metin ve birim girerek yeni duyuru yayımlar.
class DuyuruOlusturEkrani extends StatefulWidget {
  const DuyuruOlusturEkrani({super.key});

  @override
  State<DuyuruOlusturEkrani> createState() => _DuyuruOlusturEkraniState();
}

class _DuyuruOlusturEkraniState extends State<DuyuruOlusturEkrani> {
  final _formAnahtari = GlobalKey<FormState>();
  final _baslikKontrolcu = TextEditingController();
  final _ozetKontrolcu = TextEditingController();
  final _metinKontrolcu = TextEditingController();
  final _birimKontrolcu = TextEditingController();
  // Seçili tür: 'RESMİ', 'KULÜP DUYURUSU' veya 'UYGULAMA DUYURUSU'
  String _tur = 'RESMİ';

  @override
  void dispose() {
    _baslikKontrolcu.dispose();
    _ozetKontrolcu.dispose();
    _metinKontrolcu.dispose();
    _birimKontrolcu.dispose();
    super.dispose();
  }

  // Duyuru metni en az 20 karakter olmalı
  String? _metinKontrol(String? deger) {
    if (deger == null || deger.trim().length < 20) {
      return 'Duyuru metni en az 20 karakter olmalı';
    }
    return null;
  }

  void _yayimlaTiklandi() {
    if (!_formAnahtari.currentState!.validate()) return;

    // Yeni duyuruyu listenin en başına ekle (en yeni en üstte görünsün)
    duyurular.insert(
      0,
      Duyuru(
        baslik: _baslikKontrolcu.text.trim(),
        ozet: _ozetKontrolcu.text.trim(),
        metin: _metinKontrolcu.text.trim(),
        birim: _birimKontrolcu.text.trim(),
        tarih: '${bugun.day} ${aylar[bugun.month - 1]}',
        resmi: _tur == 'RESMİ',
        uygulama: _tur == 'UYGULAMA DUYURUSU',
        ikon: Icons.campaign,
        renk: const Color(0xFFFFF1C1),
        ikonRengi: const Color(0xFFD32F2F),
      ),
    );

    // Öğrencilere uygulama içi bildirim (Modül C)
    bildirimler.insert(
      0,
      Bildirim(
        baslik: 'Yeni duyuru yayımlandı',
        aciklama: '${_birimKontrolcu.text.trim()}: ${_baslikKontrolcu.text.trim()}',
        zaman: 'şimdi',
        ikon: Icons.campaign,
        tur: 'genel',
      ),
    );

    mesajGoster(context, 'Duyuru yayımlandı');
    Navigator.pop(context);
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
              const Center(child: SayfaBasligi(baslik: 'DUYURU YAYIMLA')),
              const SizedBox(height: 10),
              Center(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    for (String tur in ['RESMİ', 'KULÜP DUYURUSU', 'UYGULAMA DUYURUSU'])
                      FiltreCipi(
                        yazi: tur,
                        secili: _tur == tur,
                        tiklandi: () => setState(() => _tur = tur),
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
                    children: [
                      FormAlani(
                        etiket: 'Başlık',
                        ipucu: 'Örn. Kulüp Tanıtım Günleri',
                        kontrolcu: _baslikKontrolcu,
                        dogrulayici: bosOlamaz,
                      ),
                      FormAlani(
                        etiket: 'Kısa açıklama',
                        ipucu: 'Örn. 2-4 Aralık, Merkez Kütüphane',
                        kontrolcu: _ozetKontrolcu,
                        dogrulayici: bosOlamaz,
                      ),
                      FormAlani(
                        etiket: 'Duyuru metni',
                        ipucu: 'En az 20 karakter',
                        kontrolcu: _metinKontrolcu,
                        satirSayisi: 5,
                        dogrulayici: _metinKontrol,
                      ),
                      FormAlani(
                        etiket: 'Yayımlayan birim',
                        ipucu: 'Örn. Öğrenci İşleri',
                        kontrolcu: _birimKontrolcu,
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
