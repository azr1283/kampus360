// WIDGET TESTLERİ: Ekranların açıldığını, sayfa geçişlerinin çalıştığını ve
// küçük/büyük telefon boyutlarında taşma (overflow) hatası olmadığını kontrol eder.
// Çalıştırmak için: flutter test
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kampus360/main.dart';
import 'package:kampus360/modul_a_kulupler/basvuru_degerlendirme_ekrani.dart';
import 'package:kampus360/modul_a_kulupler/kulup_detay_ekrani.dart';
import 'package:kampus360/modul_a_kulupler/kulup_verileri.dart';
import 'package:kampus360/modul_a_kulupler/uyelik_basvurusu_ekrani.dart';
import 'package:kampus360/modul_b_etkinlikler/etkinlik_detay_ekrani.dart';
import 'package:kampus360/modul_b_etkinlikler/etkinlik_olustur_ekrani.dart';
import 'package:kampus360/modul_b_etkinlikler/etkinlik_verileri.dart';
import 'package:kampus360/modul_c_katilim/katilim_formu_ekrani.dart';
import 'package:kampus360/modul_c_katilim/katilimci_listesi_ekrani.dart';
import 'package:kampus360/modul_d_duyurular/duyuru_detay_ekrani.dart';
import 'package:kampus360/modul_d_duyurular/duyuru_olustur_ekrani.dart';
import 'package:kampus360/modul_d_duyurular/duyuru_verileri.dart';
import 'package:kampus360/modul_d_duyurular/kulup_dogrulama_ekrani.dart';
import 'package:kampus360/modul_d_duyurular/rol_yonetimi_ekrani.dart';
import 'package:kampus360/ortak/ana_ekran.dart';
import 'package:kampus360/ortak/giris_ekrani.dart';
import 'package:kampus360/ortak/kayit_ekrani.dart';
import 'package:kampus360/ortak/kullanici.dart';
import 'package:kampus360/ortak/tema.dart';

// Bir ekranı MaterialApp içinde açan yardımcı
Widget uygulamaIcinde(Widget ekran) {
  return MaterialApp(theme: uygulamaTemasi(), home: ekran);
}

// Test edilen telefon boyutları (genişlik x yükseklik, mantıksal piksel)
const List<Size> telefonBoyutlari = [
  Size(320, 568), // küçük telefon
  Size(360, 640), // orta telefon
  Size(412, 915), // büyük telefon
];

// Akış testleri gerçek bir telefon boyutunda (412x915) çalışsın
void telefonBoyutuAyarla(WidgetTester tester) {
  tester.view.physicalSize = const Size(412, 915);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('Giriş: hatalı şifrede uyarı, doğru bilgide ana ekran açılır', (tester) async {
    telefonBoyutuAyarla(tester);
    await tester.pumpWidget(const Kampus360Uygulamasi());
    expect(find.text('KAMPÜS360'), findsOneWidget);

    // Boş form gönderilirse hata mesajları görünür
    await tester.ensureVisible(find.widgetWithText(ElevatedButton, 'GİRİŞ YAP'));
    await tester.tap(find.widgetWithText(ElevatedButton, 'GİRİŞ YAP'));
    await tester.pump();
    expect(find.text('E-posta boş bırakılamaz'), findsOneWidget);

    // Yanlış şifre
    await tester.enterText(find.byType(TextFormField).at(0), 'ogrenci@kampus360.edu.tr');
    await tester.enterText(find.byType(TextFormField).at(1), 'yanlis1');
    await tester.ensureVisible(find.widgetWithText(ElevatedButton, 'GİRİŞ YAP'));
    await tester.tap(find.widgetWithText(ElevatedButton, 'GİRİŞ YAP'));
    await tester.pump();
    expect(find.text('E-posta veya şifre hatalı'), findsOneWidget);

    // Doğru şifre → Kampüs Akışı
    await tester.enterText(find.byType(TextFormField).at(1), '123456');
    await tester.ensureVisible(find.widgetWithText(ElevatedButton, 'GİRİŞ YAP'));
    await tester.tap(find.widgetWithText(ElevatedButton, 'GİRİŞ YAP'));
    await tester.pumpAndSettle();
    expect(find.text('KAMPÜS AKIŞI'), findsOneWidget);
  });

  testWidgets('Alt menü: 5 sekmenin hepsi açılır', (tester) async {
    aktifKullanici = kullanicilar[2]; // admin: bütün butonlar görünsün
    await tester.pumpWidget(uygulamaIcinde(const AnaEkran()));

    await tester.tap(find.text('Kulüpler'));
    await tester.pumpAndSettle();
    expect(find.text('KULÜPLER'), findsOneWidget);

    await tester.tap(find.text('Etkinlikler'));
    await tester.pumpAndSettle();
    expect(find.text('ETKİNLİKLER'), findsOneWidget);

    await tester.tap(find.text('Bildirimler'));
    await tester.pumpAndSettle();
    expect(find.text('BİLDİRİMLER'), findsOneWidget);

    await tester.tap(find.text('Duyurular'));
    await tester.pumpAndSettle();
    expect(find.text('DUYURULAR'), findsOneWidget);
    expect(find.text('+ DUYURU YAYIMLA'), findsOneWidget);

    await tester.tap(find.text('Akış'));
    await tester.pumpAndSettle();
    expect(find.text('KAMPÜS AKIŞI'), findsOneWidget);
  });

  testWidgets('Geçiş: kulüp kartı → detay → başvuru formu → geri', (tester) async {
    telefonBoyutuAyarla(tester);
    aktifKullanici = kullanicilar[0]; // öğrenci
    await tester.pumpWidget(uygulamaIcinde(const AnaEkran(baslangicSekmesi: 1)));
    await tester.tap(find.text('YAZILIM VE MOBİL KULÜBÜ'));
    await tester.pumpAndSettle();
    expect(find.text('ÜYELİK BAŞVURUSU YAP'), findsOneWidget);

    await tester.tap(find.text('ÜYELİK BAŞVURUSU YAP'));
    await tester.pumpAndSettle();
    expect(find.text('ÜYELİK BAŞVURUSU'), findsOneWidget);

    // Kısa öğrenci numarası doğrulama hatası verir
    await tester.enterText(find.byType(TextFormField).at(1), '3002');
    await tester.ensureVisible(find.text('BAŞVUR'));
    await tester.tap(find.text('BAŞVUR'));
    await tester.pump();
    expect(find.text('Öğrenci numarası 9 haneli olmalı.'), findsOneWidget);

    // Geri butonu (sayfanın üstüne kaydırıp dokun)
    await tester.ensureVisible(find.byIcon(Icons.undo));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.undo));
    await tester.pumpAndSettle();
    expect(find.text('ÜYELİK BAŞVURUSU YAP'), findsOneWidget);
  });

  testWidgets('Geçiş: etkinlik detayı → katılım formu → katılım bildirilir', (tester) async {
    telefonBoyutuAyarla(tester);
    aktifKullanici = kullanicilar[3]; // Elif (Fotoğraf Yürüyüşü'ne katılmamış)
    Etkinlik etkinlik = etkinlikler[3];
    int onceki = etkinlik.katilimciSayisi;
    await tester.pumpWidget(uygulamaIcinde(EtkinlikDetayEkrani(etkinlik: etkinlik)));
    await tester.tap(find.text('KATILIYORUM'));
    await tester.pumpAndSettle();
    expect(find.text('KATILIM BİLDİRİMİ'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Elif Kaya');
    await tester.enterText(find.byType(TextFormField).at(1), '100000004');
    await tester.enterText(find.byType(TextFormField).at(2), '05551112233');
    await tester.tap(find.byType(Checkbox));
    await tester.ensureVisible(find.text('KATILIMI BİLDİR'));
    await tester.tap(find.text('KATILIMI BİLDİR'));
    await tester.pumpAndSettle();
    expect(etkinlik.katilimciSayisi, onceki + 1);
    expect(find.text('KATILIYORUM'), findsOneWidget); // detay ekranına dönüldü
  });

  // Her ekran 3 farklı telefon boyutunda taşma hatası vermeden açılmalı
  Map<String, Widget Function()> ekranlar = {
    'Giriş': () => const GirisEkrani(),
    'Kayıt': () => const KayitEkrani(),
    'Ana ekran (Akış)': () => const AnaEkran(),
    'Kulüpler': () => const AnaEkran(baslangicSekmesi: 1),
    'Etkinlikler': () => const AnaEkran(baslangicSekmesi: 2),
    'Bildirimler': () => const AnaEkran(baslangicSekmesi: 3),
    'Duyurular': () => const AnaEkran(baslangicSekmesi: 4),
    'Kulüp detayı': () => KulupDetayEkrani(kulup: kulupler[0]),
    'Üyelik başvurusu': () => UyelikBasvurusuEkrani(kulup: kulupler[0]),
    'Başvuru değerlendirme': () => BasvuruDegerlendirmeEkrani(kulup: kulupler[0]),
    'Etkinlik detayı': () => EtkinlikDetayEkrani(etkinlik: etkinlikler[1]),
    'Etkinlik oluştur': () => const EtkinlikOlusturEkrani(),
    'Katılım formu': () => KatilimFormuEkrani(etkinlik: etkinlikler[2]),
    'Katılımcı listesi': () => KatilimciListesiEkrani(etkinlik: etkinlikler[2]),
    'Duyuru detayı': () => DuyuruDetayEkrani(duyuru: duyurular[0]),
    'Duyuru yayımla': () => const DuyuruOlusturEkrani(),
    'Kulüp doğrulama': () => const KulupDogrulamaEkrani(),
    'Rol yönetimi': () => const RolYonetimiEkrani(),
  };

  for (Size boyut in telefonBoyutlari) {
    ekranlar.forEach((ad, ekranOlustur) {
      testWidgets('$ad ekranı ${boyut.width.toInt()}x${boyut.height.toInt()} boyutunda taşmıyor',
          (tester) async {
        tester.view.physicalSize = boyut;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);
        aktifKullanici = kullanicilar[2]; // admin: en kalabalık görünüm
        await tester.pumpWidget(uygulamaIcinde(ekranOlustur()));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    });
  }
}
