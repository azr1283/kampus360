import 'package:flutter/material.dart';

import '../modul_b_etkinlikler/etkinlik_verileri.dart';

// MODÜL C — Katılım ve Bildirimler: veri modelleri, örnek veriler ve kurallar

// Katılım durumları
const String durumKatiliyor = 'KATILIYOR';
const String durumYedek = 'YEDEK';

// Bir öğrencinin bir etkinliğe katılım kaydı (model)
class Katilim {
  Etkinlik etkinlik; // hangi etkinliğe katılıyor
  String adSoyad;
  String ogrenciNo;
  String telefon;
  String eposta; // katılımı bildiren kullanıcının e-postası
  String durum; // KATILIYOR veya YEDEK
  int yedekSirasi; // yedekse kaçıncı sırada (katılıyorsa 0)

  Katilim({
    required this.etkinlik,
    required this.adSoyad,
    required this.ogrenciNo,
    required this.telefon,
    required this.eposta,
    required this.durum,
    this.yedekSirasi = 0,
  });
}

// Uygulama içi bildirim (model)
class Bildirim {
  String baslik;
  String aciklama;
  String zaman; // ör. "2 sa", "dün"
  IconData ikon;
  String tur; // 'katilim', 'basvuru' veya 'genel' (filtre çipleri için)
  bool okundu;

  Bildirim({
    required this.baslik,
    required this.aciklama,
    required this.zaman,
    required this.ikon,
    required this.tur,
    this.okundu = false,
  });
}

// Örnek (mock) katılım kayıtları. etkinlikler[0] = Flutter Atölyesi,
// etkinlikler[1] = Safranbolu Kültür Gezisi, etkinlikler[2] = Kariyer Söyleşisi
List<Katilim> katilimlar = [
  Katilim(etkinlik: etkinlikler[0], adSoyad: 'Deniz Yaman', ogrenciNo: '100000001',
      telefon: '05550000001', eposta: 'ogrenci@kampus360.edu.tr', durum: durumKatiliyor),
  Katilim(etkinlik: etkinlikler[0], adSoyad: 'Zeynep Arslan', ogrenciNo: '100000011',
      telefon: '05550000011', eposta: 'zeynep@kampus360.edu.tr', durum: durumKatiliyor),
  Katilim(etkinlik: etkinlikler[0], adSoyad: 'Burak Şahin', ogrenciNo: '100000012',
      telefon: '05550000012', eposta: 'burak@kampus360.edu.tr', durum: durumKatiliyor),
  Katilim(etkinlik: etkinlikler[0], adSoyad: 'Elif Kaya', ogrenciNo: '100000004',
      telefon: '05550000004', eposta: 'elif@kampus360.edu.tr', durum: durumKatiliyor),
  Katilim(etkinlik: etkinlikler[1], adSoyad: 'Mert Aydın', ogrenciNo: '100000002',
      telefon: '05550000002', eposta: 'yonetici@kampus360.edu.tr', durum: durumKatiliyor),
  Katilim(etkinlik: etkinlikler[1], adSoyad: 'Selin Aksoy', ogrenciNo: '100000013',
      telefon: '05550000013', eposta: 'selin@kampus360.edu.tr', durum: durumKatiliyor),
  // Kariyer Söyleşisi dolu (80/80) olduğu için yeni gelenler yedek listeye girdi
  Katilim(etkinlik: etkinlikler[2], adSoyad: 'Ayşe Kurt', ogrenciNo: '100000014',
      telefon: '05550000014', eposta: 'ayse@kampus360.edu.tr', durum: durumYedek, yedekSirasi: 1),
  Katilim(etkinlik: etkinlikler[2], adSoyad: 'Emre Öztürk', ogrenciNo: '100000015',
      telefon: '05550000015', eposta: 'emre@kampus360.edu.tr', durum: durumYedek, yedekSirasi: 2),
  Katilim(etkinlik: etkinlikler[2], adSoyad: 'Deniz Yaman', ogrenciNo: '100000001',
      telefon: '05550000001', eposta: 'ogrenci@kampus360.edu.tr', durum: durumYedek, yedekSirasi: 3),
];

// Örnek (mock) bildirim listesi. Yeni bildirimler listenin başına eklenir.
List<Bildirim> bildirimler = [
  Bildirim(
    baslik: 'Başvurun kabul edildi',
    aciklama: 'Fotoğrafçılık Kulübü seni üye olarak ekledi.',
    zaman: '2 sa',
    ikon: Icons.check_circle,
    tur: 'basvuru',
  ),
  Bildirim(
    baslik: 'Katılımın onaylandı',
    aciklama: 'Flutter Atölyesi · 28 Kasım 14:00',
    zaman: '5 sa',
    ikon: Icons.event_available,
    tur: 'katilim',
  ),
  Bildirim(
    baslik: 'Yeni gezi yayımlandı',
    aciklama: 'Gezi ve Kültür Kulübü: Safranbolu Gezisi',
    zaman: 'dün',
    ikon: Icons.notifications,
    tur: 'genel',
    okundu: true,
  ),
  Bildirim(
    baslik: 'Yedek listeye alındın',
    aciklama: 'Kariyer Söyleşisi · sıran: 3',
    zaman: '2 gün',
    ikon: Icons.groups,
    tur: 'katilim',
    okundu: true,
  ),
];

// ---------------- KURALLAR ----------------

// Okunmamış bildirim sayısı (alt menüdeki kırmızı rozet için)
int okunmamisBildirimSayisi() {
  int sayi = 0;
  for (Bildirim bildirim in bildirimler) {
    if (!bildirim.okundu) sayi++;
  }
  return sayi;
}

// Bu kullanıcı bu etkinliğe daha önce katılım bildirmiş mi?
bool katilimVarMi(Etkinlik etkinlik, String eposta) {
  for (Katilim katilim in katilimlar) {
    if (katilim.etkinlik == etkinlik && katilim.eposta == eposta) return true;
  }
  return false;
}

// Bir etkinliğin yedek listesinde kaç kişi var?
int yedekSayisi(Etkinlik etkinlik) {
  int sayi = 0;
  for (Katilim katilim in katilimlar) {
    if (katilim.etkinlik == etkinlik && katilim.durum == durumYedek) sayi++;
  }
  return sayi;
}

// KONTENJAN KURALI: yer varsa öğrenci katılımcı olur ve katılımcı sayısı 1 artar.
// Kontenjan doluysa katılımcı sayısı değişmez, öğrenci yedek listenin sonuna eklenir.
// Böylece katılımcı sayısı hiçbir zaman kontenjanı aşamaz.
Katilim katilimOlustur(
  Etkinlik etkinlik,
  String adSoyad,
  String ogrenciNo,
  String telefon,
  String eposta,
) {
  if (kontenjanDoluMu(etkinlik)) {
    return Katilim(
      etkinlik: etkinlik,
      adSoyad: adSoyad,
      ogrenciNo: ogrenciNo,
      telefon: telefon,
      eposta: eposta,
      durum: durumYedek,
      yedekSirasi: yedekSayisi(etkinlik) + 1,
    );
  }
  etkinlik.katilimciSayisi++;
  return Katilim(
    etkinlik: etkinlik,
    adSoyad: adSoyad,
    ogrenciNo: ogrenciNo,
    telefon: telefon,
    eposta: eposta,
    durum: durumKatiliyor,
  );
}

// Telefon 05 ile başlamalı ve 11 haneli olmalı (boşluklar sayılmaz)
String? telefonKontrol(String? deger) {
  String temiz = (deger ?? '').replaceAll(' ', '');
  if (temiz.length != 11 || !temiz.startsWith('05') || int.tryParse(temiz) == null) {
    return 'Telefon 05 ile başlayan 11 haneli olmalı';
  }
  return null;
}
