import 'package:flutter/material.dart';

// MODÜL B — Etkinlik ve Gezi: veri modeli, örnek veriler ve kurallar

// Bir etkinliğin / gezinin bilgilerini tutan sınıf (model)
class Etkinlik {
  String ad;
  String tur; // 'Etkinlik' veya 'Gezi'
  DateTime tarih; // tarih ve saat birlikte tutulur
  String yer;
  int kontenjan; // en fazla kaç kişi katılabilir
  int katilimciSayisi; // şu an kaç kişi katılıyor
  String aciklama;
  String duzenleyen; // etkinliği düzenleyen kulüp
  IconData ikon; // afiş yerine gösterilen ikon
  Color renk; // afişin arka plan rengi
  Color ikonRengi;

  Etkinlik({
    required this.ad,
    required this.tur,
    required this.tarih,
    required this.yer,
    required this.kontenjan,
    required this.katilimciSayisi,
    required this.aciklama,
    required this.duzenleyen,
    required this.ikon,
    required this.renk,
    required this.ikonRengi,
  });
}

// "Bugün" tarihi. Örnek veriler tasarımdaki gibi görünsün diye sabit bir tarih
// kullandık (ilerleme raporunun tarihi). Gerçek tarihi kullanmak için:
//   DateTime bugun = DateTime.now();
DateTime bugun = DateTime(2026, 11, 24);

// Örnek (mock) etkinlik listesi. Gerçek veritabanı yerine bu liste kullanılıyor.
List<Etkinlik> etkinlikler = [
  Etkinlik(
    ad: 'Flutter Atölyesi',
    tur: 'Etkinlik',
    tarih: DateTime(2026, 11, 28, 14, 0),
    yer: 'Amfi 2',
    kontenjan: 40,
    katilimciSayisi: 32,
    aciklama: 'Flutter ile basit bir mobil uygulama yapacağız. '
        'Bilgisayarını getirmeyi unutma.',
    duzenleyen: 'Yazılım ve Mobil Kulübü',
    ikon: Icons.laptop_mac,
    renk: const Color(0xFF5B8DEF),
    ikonRengi: const Color(0xFF1E1E2E),
  ),
  Etkinlik(
    ad: 'Safranbolu Kültür Gezisi',
    tur: 'Gezi',
    tarih: DateTime(2026, 12, 6, 8, 30),
    yer: 'Kampüs Ana Kapı - Safranbolu',
    kontenjan: 45,
    katilimciSayisi: 38,
    aciklama: "Tarihi çarşıyı ve Hıdırlık Tepesi'ni gezeceğiz. "
        'Öğle yemeği dahil, müze girişleri kişiye aittir.',
    duzenleyen: 'Gezi ve Kültür Kulübü',
    ikon: Icons.holiday_village,
    renk: const Color(0xFFA8D8F0),
    ikonRengi: const Color(0xFFB5402F),
  ),
  Etkinlik(
    ad: 'Kariyer Söyleşisi',
    tur: 'Etkinlik',
    tarih: DateTime(2026, 12, 3, 13, 30),
    yer: 'Kongre Merkezi',
    kontenjan: 80,
    katilimciSayisi: 80,
    aciklama: 'Mezunlarımız iş hayatına geçiş deneyimlerini anlatıyor.',
    duzenleyen: 'Kariyer Merkezi',
    ikon: Icons.mic,
    renk: const Color(0xFF5E3D9C),
    ikonRengi: const Color(0xFFFFC857),
  ),
  Etkinlik(
    ad: 'Fotoğraf Yürüyüşü',
    tur: 'Etkinlik',
    tarih: DateTime(2026, 12, 14, 10, 0),
    yer: 'Kampüs Göleti',
    kontenjan: 25,
    katilimciSayisi: 12,
    aciklama: 'Kampüs göleti çevresinde doğa fotoğrafı çekeceğiz.',
    duzenleyen: 'Fotoğrafçılık Kulübü',
    ikon: Icons.park,
    renk: const Color(0xFFCDEBF7),
    ikonRengi: const Color(0xFF2E7D32),
  ),
  // Geçmiş etkinlikler ("GEÇMİŞ" sekmesinde görünür)
  Etkinlik(
    ad: 'Kulüp Tanışma Kahvaltısı',
    tur: 'Etkinlik',
    tarih: DateTime(2026, 11, 15, 9, 30),
    yer: 'Merkez Yemekhane',
    kontenjan: 60,
    katilimciSayisi: 54,
    aciklama: 'Yeni dönemde kulüpler ve üyeler tanıştı.',
    duzenleyen: 'Gezi ve Kültür Kulübü',
    ikon: Icons.free_breakfast,
    renk: const Color(0xFFFFE0B2),
    ikonRengi: const Color(0xFF8D4E00),
  ),
  Etkinlik(
    ad: 'Kamp Ateşi Gecesi',
    tur: 'Gezi',
    tarih: DateTime(2026, 11, 8, 19, 0),
    yer: 'Yenice Ormanları',
    kontenjan: 30,
    katilimciSayisi: 30,
    aciklama: 'Doğa yürüyüşü ve kamp ateşi etkinliği.',
    duzenleyen: 'Dağcılık ve Doğa Sporları',
    ikon: Icons.local_fire_department,
    renk: const Color(0xFF263238),
    ikonRengi: const Color(0xFFFF7043),
  ),
];

// ---------------- KURALLAR ----------------

// KURAL 1 — Kontenjan kuralı: katılımcı sayısı kontenjana ulaştıysa etkinlik doludur.
bool kontenjanDoluMu(Etkinlik etkinlik) {
  return etkinlik.katilimciSayisi >= etkinlik.kontenjan;
}

// KURAL 2 — Tarih kuralı: etkinlik tarihi "bugün"den sonraysa yaklaşan etkinliktir.
bool yaklasanMi(Etkinlik etkinlik, DateTime bugun) {
  return etkinlik.tarih.isAfter(bugun);
}

// Kartlarda görünen kontenjan yazısı: "32/40" veya "80/80 (dolu)"
String kontenjanYazisi(Etkinlik etkinlik) {
  String yazi = '${etkinlik.katilimciSayisi}/${etkinlik.kontenjan}';
  if (kontenjanDoluMu(etkinlik)) {
    yazi = '$yazi (dolu)';
  }
  return yazi;
}

// ---------------- FORM YARDIMCILARI (Etkinlik Oluştur ekranı) ----------------

// "28.11.2026" ve "14:00" yazılarını tek bir DateTime değerine çevirir.
// Yazı hatalıysa null döndürür.
DateTime? tarihVeSaatiCevir(String tarihYazisi, String saatYazisi) {
  List<String> tarihParcalari = tarihYazisi.trim().split('.');
  List<String> saatParcalari = saatYazisi.trim().split(':');
  if (tarihParcalari.length != 3 || saatParcalari.length != 2) return null;

  int? gun = int.tryParse(tarihParcalari[0]);
  int? ay = int.tryParse(tarihParcalari[1]);
  int? yil = int.tryParse(tarihParcalari[2]);
  int? saat = int.tryParse(saatParcalari[0]);
  int? dakika = int.tryParse(saatParcalari[1]);
  if (gun == null || ay == null || yil == null || saat == null || dakika == null) {
    return null;
  }
  if (saat < 0 || saat > 23 || dakika < 0 || dakika > 59) return null;

  DateTime sonuc = DateTime(yil, ay, gun, saat, dakika);
  // 31.02.2026 gibi olmayan bir tarih yazıldıysa DateTime onu Mart'a kaydırır.
  // Gün ve ay değiştiyse tarih geçersiz demektir.
  if (sonuc.day != gun || sonuc.month != ay) return null;
  return sonuc;
}

String? tarihKontrol(String? deger) {
  if (deger == null || deger.trim().isEmpty) return 'Tarih boş olamaz';
  // Saat olarak geçerli bir değer verip sadece tarihi kontrol ediyoruz
  if (tarihVeSaatiCevir(deger, '12:00') == null) return 'gg.aa.yyyy yaz';
  return null;
}

String? saatKontrol(String? deger) {
  if (deger == null || deger.trim().isEmpty) return 'Saat boş olamaz';
  if (tarihVeSaatiCevir('01.01.2026', deger) == null) return 'ss:dd yaz';
  return null;
}

String? kontenjanKontrol(String? deger) {
  int? sayi = int.tryParse(deger ?? '');
  if (sayi == null || sayi < 1) return 'Kontenjan 1 veya daha büyük bir sayı olmalı';
  return null;
}
