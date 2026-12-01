import 'package:flutter/material.dart';

import 'kullanici.dart';
import 'ortak_widgetlar.dart';
import 'yardimcilar.dart';

// EKRAN 1b — KAYIT OL (Ortak Çekirdek)
// Ad, öğrenci no, e-posta, şifre ve rol seçilerek yeni hesap oluşturulur.
class KayitEkrani extends StatefulWidget {
  const KayitEkrani({super.key});

  @override
  State<KayitEkrani> createState() => _KayitEkraniState();
}

class _KayitEkraniState extends State<KayitEkrani> {
  final _formAnahtari = GlobalKey<FormState>();
  final _adSoyadKontrolcu = TextEditingController();
  final _ogrenciNoKontrolcu = TextEditingController();
  final _epostaKontrolcu = TextEditingController();
  final _sifreKontrolcu = TextEditingController();
  final _sifreTekrarKontrolcu = TextEditingController();

  // Seçili rol. Varsayılan: öğrenci. Çipe basılınca setState ile değişir.
  String _seciliRol = rolOgrenci;

  @override
  void dispose() {
    _adSoyadKontrolcu.dispose();
    _ogrenciNoKontrolcu.dispose();
    _epostaKontrolcu.dispose();
    _sifreKontrolcu.dispose();
    _sifreTekrarKontrolcu.dispose();
    super.dispose();
  }

  // Şifre tekrar alanı, ilk şifreyle aynı olmalı
  String? _sifreTekrarKontrol(String? deger) {
    if (deger != _sifreKontrolcu.text) {
      return 'Şifreler aynı değil';
    }
    return null;
  }

  void _kayitOlTiklandi() {
    // 1. Bütün alanları kontrol et
    if (!_formAnahtari.currentState!.validate()) return;

    // 2. Aynı e-postayla kayıtlı biri var mı?
    String eposta = _epostaKontrolcu.text.trim();
    if (epostaKayitliMi(eposta)) {
      mesajGoster(context, 'Bu e-posta ile zaten kayıt olunmuş');
      return;
    }

    // 3. Yeni kullanıcıyı örnek listeye ekle
    kullanicilar.add(
      Kullanici(
        adSoyad: _adSoyadKontrolcu.text.trim(),
        ogrenciNo: _ogrenciNoKontrolcu.text.trim(),
        eposta: eposta,
        sifre: _sifreKontrolcu.text,
        rol: _seciliRol,
      ),
    );

    // 4. Bilgi ver ve giriş ekranına geri dön
    mesajGoster(context, 'Kayıt başarılı! Şimdi giriş yapabilirsin.');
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
              const SizedBox(height: 16),
              const Center(child: SayfaBasligi(baslik: 'KAYIT OL')),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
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
                        etiket: 'E-posta',
                        kontrolcu: _epostaKontrolcu,
                        klavyeTipi: TextInputType.emailAddress,
                        dogrulayici: epostaKontrol,
                      ),
                      FormAlani(
                        etiket: 'Şifre',
                        kontrolcu: _sifreKontrolcu,
                        gizli: true,
                        dogrulayici: sifreKontrol,
                      ),
                      FormAlani(
                        etiket: 'Şifre (tekrar)',
                        kontrolcu: _sifreTekrarKontrolcu,
                        gizli: true,
                        dogrulayici: _sifreTekrarKontrol,
                      ),
                      const SizedBox(height: 8),
                      const Text('Rolün', style: TextStyle(fontSize: 13)),
                      const SizedBox(height: 6),
                      // Rol seçimi: iki çipten biri seçili olur
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          FiltreCipi(
                            yazi: 'ÖĞRENCİ',
                            secili: _seciliRol == rolOgrenci,
                            tiklandi: () => setState(() => _seciliRol = rolOgrenci),
                          ),
                          FiltreCipi(
                            yazi: 'KULÜP YÖNETİCİSİ',
                            secili: _seciliRol == rolKulupYoneticisi,
                            tiklandi: () => setState(() => _seciliRol = rolKulupYoneticisi),
                          ),
                        ],
                      ),
                      const SizedBox(height: 36),
                      SiyahButon(yazi: 'KAYIT OL', tiklandi: _kayitOlTiklandi),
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
