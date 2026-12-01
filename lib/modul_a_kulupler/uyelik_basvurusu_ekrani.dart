import 'package:flutter/material.dart';

import '../modul_b_etkinlikler/etkinlik_verileri.dart';
import '../ortak/kullanici.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/tema.dart';
import '../ortak/yardimcilar.dart';
import 'kulup_verileri.dart';

// EKRAN 4a — ÜYELİK BAŞVURUSU VE DURUM (Modül A)
// Doğrulamalı başvuru formu ve öğrencinin başvurularının durumu.
class UyelikBasvurusuEkrani extends StatefulWidget {
  final Kulup kulup; // hangi kulübe başvuruluyor

  const UyelikBasvurusuEkrani({super.key, required this.kulup});

  @override
  State<UyelikBasvurusuEkrani> createState() => _UyelikBasvurusuEkraniState();
}

class _UyelikBasvurusuEkraniState extends State<UyelikBasvurusuEkrani> {
  final _formAnahtari = GlobalKey<FormState>();
  final _adSoyadKontrolcu = TextEditingController();
  final _ogrenciNoKontrolcu = TextEditingController();
  final _bolumKontrolcu = TextEditingController();
  final _nedenKontrolcu = TextEditingController();

  @override
  void dispose() {
    _adSoyadKontrolcu.dispose();
    _ogrenciNoKontrolcu.dispose();
    _bolumKontrolcu.dispose();
    _nedenKontrolcu.dispose();
    super.dispose();
  }

  void _basvurTiklandi() {
    // 1. Form kuralları: boş alan yok, öğrenci no 9 hane, neden en az 20 karakter
    if (!_formAnahtari.currentState!.validate()) return;

    // 2. Yeni başvuruyu "BEKLEMEDE" durumuyla listeye ekle
    setState(() {
      basvurular.add(
        Basvuru(
          kulupAdi: widget.kulup.ad,
          adSoyad: _adSoyadKontrolcu.text.trim(),
          ogrenciNo: _ogrenciNoKontrolcu.text.trim(),
          bolum: _bolumKontrolcu.text.trim(),
          neden: _nedenKontrolcu.text.trim(),
          durum: durumBeklemede,
          tarih: '${bugun.day} ${aylar[bugun.month - 1]}',
          basvuranEposta: aktifKullanici!.eposta,
        ),
      );
    });

    // 3. Formu temizle ve bilgi ver
    _formAnahtari.currentState!.reset();
    _adSoyadKontrolcu.clear();
    _ogrenciNoKontrolcu.clear();
    _bolumKontrolcu.clear();
    _nedenKontrolcu.clear();
    mesajGoster(context, 'Başvurun alındı. Durum: BEKLEMEDE');
  }

  @override
  Widget build(BuildContext context) {
    // Sadece giriş yapan kullanıcının başvuruları
    List<Basvuru> basvurularim = [];
    for (Basvuru basvuru in basvurular) {
      if (basvuru.basvuranEposta == aktifKullanici!.eposta) {
        basvurularim.add(basvuru);
      }
    }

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
                child: SayfaBasligi(baslik: 'ÜYELİK BAŞVURUSU', altBaslik: widget.kulup.ad),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Form(
                  key: _formAnahtari,
                  child: Column(
                    children: [
                      FormAlani(
                        etiket: 'Ad Soyad',
                        ipucu: 'Adın ve soyadın',
                        kontrolcu: _adSoyadKontrolcu,
                        dogrulayici: bosOlamaz,
                      ),
                      FormAlani(
                        etiket: 'Öğrenci No',
                        ipucu: '9 haneli numaran',
                        kontrolcu: _ogrenciNoKontrolcu,
                        klavyeTipi: TextInputType.number,
                        dogrulayici: ogrenciNoKontrol,
                      ),
                      FormAlani(
                        etiket: 'Bölüm',
                        ipucu: 'Örn. Bilgisayar Mühendisliği',
                        kontrolcu: _bolumKontrolcu,
                        dogrulayici: bosOlamaz,
                      ),
                      FormAlani(
                        etiket: 'Neden katılmak istiyorsun?',
                        ipucu: 'En az 20 karakter yaz',
                        kontrolcu: _nedenKontrolcu,
                        satirSayisi: 3,
                        dogrulayici: nedenKontrol,
                      ),
                      const SizedBox(height: 16),
                      SiyahButon(yazi: 'BAŞVUR', tiklandi: _basvurTiklandi),
                    ],
                  ),
                ),
              ),
              const BolumBasligi(yazi: 'BAŞVURULARIM'),
              if (basvurularim.isEmpty)
                const Text('Henüz başvurun yok', style: TextStyle(fontSize: 12)),
              for (Basvuru basvuru in basvurularim)
                Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: Renkler.gri,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              basvuru.kulupAdi,
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
                            ),
                            Text(
                              'Başvuru: ${basvuru.tarih}',
                              style: const TextStyle(fontSize: 11, color: Renkler.yaziGrisi),
                            ),
                          ],
                        ),
                      ),
                      DurumRozeti(yazi: basvuru.durum, renk: durumRengi(basvuru.durum)),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
