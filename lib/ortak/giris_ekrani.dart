import 'package:flutter/material.dart';

import 'ana_ekran.dart';
import 'kayit_ekrani.dart';
import 'kullanici.dart';
import 'ortak_widgetlar.dart';
import 'tema.dart';
import 'yardimcilar.dart';

// EKRAN 1a — GİRİŞ YAP (Ortak Çekirdek)
// Kullanıcı e-posta ve şifresiyle giriş yapar, rolüne göre ilgili sekmeye yönlenir.
class GirisEkrani extends StatefulWidget {
  const GirisEkrani({super.key});

  @override
  State<GirisEkrani> createState() => _GirisEkraniState();
}

class _GirisEkraniState extends State<GirisEkrani> {
  // Formdaki bütün alanları birlikte kontrol (validate) etmek için anahtar
  final _formAnahtari = GlobalKey<FormState>();
  // Alanlara yazılan metinleri okumak için kontrolcüler
  final _epostaKontrolcu = TextEditingController();
  final _sifreKontrolcu = TextEditingController();

  // Ekran kapanınca kontrolcüleri bellekten temizle
  @override
  void dispose() {
    _epostaKontrolcu.dispose();
    _sifreKontrolcu.dispose();
    super.dispose();
  }

  // "GİRİŞ YAP" butonuna basılınca çalışır
  void _girisYapTiklandi() {
    // 1. Form kurallarını kontrol et (boş alan, e-posta biçimi, şifre uzunluğu)
    if (!_formAnahtari.currentState!.validate()) {
      return; // hata varsa alanların altında kırmızı yazı çıkar, devam etme
    }

    // 2. Örnek kullanıcı listesinde bu e-posta ve şifre var mı?
    Kullanici? kullanici = girisKontrol(
      _epostaKontrolcu.text.trim(),
      _sifreKontrolcu.text,
    );
    if (kullanici == null) {
      mesajGoster(context, 'E-posta veya şifre hatalı');
      return;
    }

    // 3. Giriş başarılı: giriş yapan kullanıcıyı kaydet
    aktifKullanici = kullanici;

    // 4. Rolüne göre hangi sekmenin açılacağını seç
    int baslangicSekmesi = 0; // öğrenci → Akış
    if (kullanici.rol == rolKulupYoneticisi) {
      baslangicSekmesi = 2; // kulüp yöneticisi → Etkinlikler
    } else if (kullanici.rol == rolAdmin) {
      baslangicSekmesi = 4; // admin → Duyurular (yönetim alanı burada)
    }

    // 5. Giriş ekranını kapatıp ana ekrana geç.
    // pushReplacement kullandık: geri tuşuna basınca tekrar girişe dönülmez.
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => AnaEkran(baslangicSekmesi: baslangicSekmesi),
      ),
    );
    mesajGoster(context, 'Hoş geldin ${kullanici.adSoyad} (${kullanici.rol})');
  }

  // "Şifremi unuttum" yazısına basılınca bilgi penceresi açılır
  void _sifremiUnuttumTiklandi() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Şifre sıfırlama'),
        content: const Text(
          'Şifre sıfırlama bağlantısı, Firebase Auth eklendikten sonra '
          'e-posta adresine gönderilecek.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // pencereyi kapat
            child: const Text('TAMAM'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // SingleChildScrollView: klavye açılınca ekran kaydırılabilsin
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
          child: Form(
            key: _formAnahtari,
            child: Column(
              children: [
                const SizedBox(height: 40),
                // Logo: açık gri daire içinde üniversite ikonu
                Container(
                  width: 110,
                  height: 110,
                  decoration: const BoxDecoration(
                    color: Renkler.acikGri,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.account_balance, size: 56, color: Renkler.siyah),
                ),
                const SizedBox(height: 16),
                const Text(
                  'KAMPÜS360',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
                ),
                const Text(
                  'kulüpler, etkinlikler ve duyurular tek yerde',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Renkler.yaziGrisi),
                ),
                const SizedBox(height: 36),
                const SayfaBasligi(baslik: 'GİRİŞ YAP'),
                const SizedBox(height: 16),
                FormAlani(
                  etiket: 'E-posta',
                  ipucu: 'ornek@ogrenci.edu.tr',
                  kontrolcu: _epostaKontrolcu,
                  klavyeTipi: TextInputType.emailAddress,
                  dogrulayici: epostaKontrol,
                ),
                FormAlani(
                  etiket: 'Şifre',
                  ipucu: '••••••••',
                  kontrolcu: _sifreKontrolcu,
                  gizli: true,
                  dogrulayici: sifreKontrol,
                ),
                // "Şifremi unuttum" sağa yaslı
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: _sifremiUnuttumTiklandi,
                    child: const Text(
                      'Şifremi unuttum',
                      style: TextStyle(fontSize: 12, color: Renkler.yaziGrisi),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                SiyahButon(yazi: 'GİRİŞ YAP', tiklandi: _girisYapTiklandi),
                const SizedBox(height: 16),
                // Hesabı olmayan kullanıcı kayıt ekranına geçer
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const KayitEkrani()),
                    );
                  },
                  // Wrap: dar ekranda sığmazsa ikinci yazı alt satıra geçer
                  child: const Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      Text('Hesabın yok mu? ', style: TextStyle(fontSize: 13)),
                      Text(
                        'Kayıt ol',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                // Öğretmenin uygulamayı kolayca deneyebilmesi için örnek hesap
                const Text(
                  'Deneme hesabı: ogrenci@kampus360.edu.tr · 123456',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11, color: Renkler.yaziGrisi),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
