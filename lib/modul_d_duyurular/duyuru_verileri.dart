import 'package:flutter/material.dart';

// MODÜL D — Resmî Duyurular ve Yönetim: veri modeli ve örnek veriler

// Bir duyurunun bilgilerini tutan sınıf (model)
class Duyuru {
  String baslik;
  String ozet; // kartta görünen kısa açıklama
  String metin; // detay sayfasında görünen tam metin
  String birim; // yayımlayan birim (ör. Öğrenci İşleri)
  String tarih; // ör. "24 Kasım"
  bool resmi; // true: üniversitenin resmî duyurusu, false: kulüp duyurusu
  bool uygulama; // true: uygulamanın kendisiyle ilgili duyuru (sürüm, bakım vb.)
  IconData ikon;
  Color renk;
  Color ikonRengi;

  Duyuru({
    required this.baslik,
    required this.ozet,
    required this.metin,
    required this.birim,
    required this.tarih,
    required this.resmi,
    this.uygulama = false, // verilmezse uygulama duyurusu değildir
    required this.ikon,
    required this.renk,
    required this.ikonRengi,
  });
}

// Duyurunun hangi çipte (bölümde) görüneceğini söyler
String duyuruTuru(Duyuru duyuru) {
  if (duyuru.uygulama) return 'UYGULAMA';
  if (duyuru.resmi) return 'RESMİ';
  return 'KULÜP DUYURULARI';
}

// Örnek (mock) duyuru listesi. Yeni duyurular listenin başına eklenir.
List<Duyuru> duyurular = [
  // Uygulama ile ilgili duyurular (UYGULAMA DUYURULARI bölümünde görünür)
  Duyuru(
    baslik: 'Kampüs360 Yeni Sürüm',
    ozet: 'Bildirimler artık bölümlere ayrıldı',
    metin: 'Uygulamanın yeni sürümünde bildirimler kişisel bildirimler ve '
        'uygulama bildirimleri olarak iki ayrı bölümde gösteriliyor.',
    birim: 'Kampüs360 Ekibi',
    tarih: '23 Kasım',
    resmi: false,
    uygulama: true,
    ikon: Icons.system_update,
    renk: const Color(0xFFE8F5E9),
    ikonRengi: const Color(0xFF2E7D32),
  ),
  Duyuru(
    baslik: 'Planlı Bakım Çalışması',
    ozet: '30 Kasım 02:00-04:00 arası',
    metin: 'Sunucu bakımı nedeniyle uygulama 30 Kasım gecesi 02:00-04:00 '
        'saatleri arasında kısa süreli kullanılamayabilir.',
    birim: 'Kampüs360 Ekibi',
    tarih: '22 Kasım',
    resmi: false,
    uygulama: true,
    ikon: Icons.build_circle,
    renk: const Color(0xFFE3F2FD),
    ikonRengi: const Color(0xFF1E4FD8),
  ),
  Duyuru(
    baslik: 'Kulüp Tanıtım Günleri',
    ozet: '2-4 Aralık, Merkez Kütüphane',
    metin: 'Öğrenci kulüpleri 2-4 Aralık tarihleri arasında Merkez Kütüphane '
        'önünde stant açacak. Bütün öğrencilerimiz davetlidir; kulüplerle '
        'tanışabilir ve yerinde üyelik başvurusu yapabilirsiniz.',
    birim: 'Öğrenci İşleri',
    tarih: '24 Kasım',
    resmi: true,
    ikon: Icons.campaign,
    renk: const Color(0xFFFFF1C1),
    ikonRengi: const Color(0xFFD32F2F),
  ),
  Duyuru(
    baslik: 'Final Sınav Takvimi',
    ozet: "Sınavlar 5 Ocak'ta başlıyor",
    metin: '2026-2027 Güz dönemi final sınavları 5 Ocak tarihinde başlayacaktır. '
        'Sınav yerleri ve saatleri bölüm sayfalarında ilan edilecektir.',
    birim: 'Rektörlük',
    tarih: '20 Kasım',
    resmi: true,
    ikon: Icons.view_agenda,
    renk: const Color(0xFFDFF0D8),
    ikonRengi: const Color(0xFFE65100),
  ),
  Duyuru(
    baslik: 'Fotoğraf Sergisi Açılıyor',
    ozet: 'Kültür Merkezi fuayesi, 10 Aralık',
    metin: 'Kulübümüzün dönem sonu fotoğraf sergisi 10 Aralık\'ta Kültür '
        'Merkezi fuayesinde açılıyor. Herkesi bekliyoruz.',
    birim: 'Fotoğrafçılık Kulübü',
    tarih: '22 Kasım',
    resmi: false,
    ikon: Icons.photo,
    renk: const Color(0xFFFFD6E7),
    ikonRengi: const Color(0xFFC2185B),
  ),
  Duyuru(
    baslik: 'Yeni Oyun Seçmeleri',
    ozet: 'Kültür Merkezi Küçük Sahne',
    metin: 'Bahar dönemi oyunumuz için seçmeler 9 Aralık Çarşamba 17:30\'da. '
        'Deneyim gerekmez, gelmen yeterli.',
    birim: 'Tiyatro Kulübü',
    tarih: '21 Kasım',
    resmi: false,
    ikon: Icons.theater_comedy,
    renk: const Color(0xFFFFF1D6),
    ikonRengi: const Color(0xFFE65100),
  ),
];
