import 'package:flutter/material.dart';

import '../ortak/tema.dart';

// MODÜL A — Kulüpler ve Üyelik: veri modelleri, örnek veriler ve kurallar

// Bir kulübün bilgilerini tutan sınıf (model)
class Kulup {
  String ad;
  String kategori; // Teknoloji, Sanat, Spor veya Gezi
  int uyeSayisi;
  String toplanti; // ör. "Salı 17:00"
  String yer;
  String aciklama;
  IconData ikon; // kulüp logosu yerine gösterilen ikon
  Color renk; // ikonun arka plan rengi
  Color ikonRengi;
  bool dogrulandi; // admin onayladı mı? (onaylanmayan kulüp listede görünmez)
  List<String> uyeler; // üye listesinde gösterilen isimler

  Kulup({
    required this.ad,
    required this.kategori,
    required this.uyeSayisi,
    required this.toplanti,
    required this.yer,
    required this.aciklama,
    required this.ikon,
    required this.renk,
    required this.ikonRengi,
    required this.dogrulandi,
    required this.uyeler,
  });
}

// Başvuru durumları
const String durumBeklemede = 'BEKLEMEDE';
const String durumKabul = 'KABUL EDİLDİ';
const String durumRet = 'REDDEDİLDİ';

// Bir üyelik başvurusunun bilgilerini tutan sınıf (model)
class Basvuru {
  String kulupAdi;
  String adSoyad;
  String ogrenciNo;
  String bolum;
  String neden;
  String durum; // BEKLEMEDE, KABUL EDİLDİ veya REDDEDİLDİ
  String tarih; // ör. "12 Kasım"
  String basvuranEposta; // "Başvurularım" listesini süzmek için

  Basvuru({
    required this.kulupAdi,
    required this.adSoyad,
    required this.ogrenciNo,
    required this.bolum,
    required this.neden,
    required this.durum,
    required this.tarih,
    required this.basvuranEposta,
  });
}

// Örnek (mock) kulüp listesi
List<Kulup> kulupler = [
  Kulup(
    ad: 'Yazılım ve Mobil Kulübü',
    kategori: 'Teknoloji',
    uyeSayisi: 214,
    toplanti: 'Salı 17:00',
    yer: 'Mühendislik Fakültesi B-104',
    aciklama: 'Mobil uygulama ve web üzerine atölyeler düzenliyoruz. '
        'Her seviyeden öğrenciye açığız.',
    ikon: Icons.code,
    renk: const Color(0xFFCFE0FF),
    ikonRengi: const Color(0xFF1E4FD8),
    dogrulandi: true,
    uyeler: ['Zeynep Arslan', 'Burak Şahin', 'Selin Aksoy'],
  ),
  Kulup(
    ad: 'Fotoğrafçılık Kulübü',
    kategori: 'Sanat',
    uyeSayisi: 156,
    toplanti: 'Perşembe 16:00',
    yer: 'Güzel Sanatlar Fakültesi Z-12',
    aciklama: 'Fotoğraf yürüyüşleri, sergiler ve temel çekim eğitimleri.',
    ikon: Icons.photo_camera,
    renk: const Color(0xFFFFD6E7),
    ikonRengi: const Color(0xFFC2185B),
    dogrulandi: true,
    uyeler: ['Deniz Yaman', 'Ayşe Kurt'],
  ),
  Kulup(
    ad: 'Dağcılık ve Doğa Sporları',
    kategori: 'Spor',
    uyeSayisi: 98,
    toplanti: 'Cuma 18:00',
    yer: 'Spor Salonu Toplantı Odası',
    aciklama: 'Doğa yürüyüşleri, kamp ve tırmanış etkinlikleri yapıyoruz.',
    ikon: Icons.landscape,
    renk: const Color(0xFFBBDEFB),
    ikonRengi: const Color(0xFF455A64),
    dogrulandi: true,
    uyeler: ['Emre Öztürk', 'Mehmet Çelik'],
  ),
  Kulup(
    ad: 'Tiyatro Kulübü',
    kategori: 'Sanat',
    uyeSayisi: 73,
    toplanti: 'Çarşamba 17:30',
    yer: 'Kültür Merkezi Küçük Sahne',
    aciklama: 'Her dönem bir oyun sahneliyoruz. Oyunculuk deneyimi gerekmez.',
    ikon: Icons.theater_comedy,
    renk: const Color(0xFFFFF1D6),
    ikonRengi: const Color(0xFFE65100),
    dogrulandi: true,
    uyeler: ['Selin Aksoy'],
  ),
  Kulup(
    ad: 'Gezi ve Kültür Kulübü',
    kategori: 'Gezi',
    uyeSayisi: 120,
    toplanti: 'Pazartesi 18:00',
    yer: 'Öğrenci Merkezi 2. Kat',
    aciklama: 'Yakın şehirlere günübirlik kültür gezileri düzenliyoruz.',
    ikon: Icons.luggage,
    renk: const Color(0xFFDCEDC8),
    ikonRengi: const Color(0xFF33691E),
    dogrulandi: true,
    uyeler: ['Elif Kaya', 'Mert Aydın'],
  ),
  // Admin onayı bekleyen kulüpler (Modül D — Kulüp doğrulama ekranında görünür)
  Kulup(
    ad: 'Satranç Kulübü',
    kategori: 'Spor',
    uyeSayisi: 12,
    toplanti: 'Salı 19:00',
    yer: 'Kütüphane Grup Çalışma Odası',
    aciklama: 'Haftalık turnuvalar ve başlangıç seviyesi satranç dersleri.',
    ikon: Icons.extension,
    renk: const Color(0xFFE0E0E0),
    ikonRengi: Renkler.siyah,
    dogrulandi: false,
    uyeler: ['Can Demir'],
  ),
  Kulup(
    ad: 'Müzik Kulübü',
    kategori: 'Sanat',
    uyeSayisi: 18,
    toplanti: 'Perşembe 18:30',
    yer: 'Kültür Merkezi Prova Odası',
    aciklama: 'Koro ve küçük grup çalışmaları yapıyoruz.',
    ikon: Icons.music_note,
    renk: const Color(0xFFE1D5F5),
    ikonRengi: const Color(0xFF5E35B1),
    dogrulandi: false,
    uyeler: ['Zeynep Arslan'],
  ),
];

// Örnek (mock) başvuru listesi
List<Basvuru> basvurular = [
  Basvuru(
    kulupAdi: 'Fotoğrafçılık Kulübü',
    adSoyad: 'Deniz Yaman',
    ogrenciNo: '100000001',
    bolum: 'Bilgisayar Mühendisliği',
    neden: 'Fotoğraf çekmeyi öğrenmek ve sergilere katılmak istiyorum.',
    durum: durumKabul,
    tarih: '12 Kasım',
    basvuranEposta: 'ogrenci@kampus360.edu.tr',
  ),
  Basvuru(
    kulupAdi: 'Dağcılık ve Doğa Sporları',
    adSoyad: 'Deniz Yaman',
    ogrenciNo: '100000001',
    bolum: 'Bilgisayar Mühendisliği',
    neden: 'Doğa yürüyüşlerine ve kamplara katılmak istiyorum.',
    durum: durumBeklemede,
    tarih: '20 Kasım',
    basvuranEposta: 'ogrenci@kampus360.edu.tr',
  ),
  Basvuru(
    kulupAdi: 'Yazılım ve Mobil Kulübü',
    adSoyad: 'Elif Kaya',
    ogrenciNo: '100000004',
    bolum: 'Yazılım Mühendisliği',
    neden: 'Flutter öğrenip kulübün mobil projelerinde görev almak istiyorum.',
    durum: durumBeklemede,
    tarih: '21 Kasım',
    basvuranEposta: 'elif@kampus360.edu.tr',
  ),
  Basvuru(
    kulupAdi: 'Yazılım ve Mobil Kulübü',
    adSoyad: 'Can Demir',
    ogrenciNo: '100000005',
    bolum: 'Elektrik-Elektronik Mühendisliği',
    neden: 'Web ve mobil atölyelerine katılıp ekip çalışması yapmak istiyorum.',
    durum: durumBeklemede,
    tarih: '22 Kasım',
    basvuranEposta: 'can@kampus360.edu.tr',
  ),
];

// Başvuru durumuna göre rozet rengi
Color durumRengi(String durum) {
  if (durum == durumKabul) return Renkler.yesil;
  if (durum == durumRet) return Renkler.kirmizi;
  return Renkler.sari; // beklemede
}

// "Neden katılmak istiyorsun?" alanı en az 20 karakter olmalı
String? nedenKontrol(String? deger) {
  if (deger == null || deger.trim().length < 20) {
    return 'En az 20 karakter yazmalısın';
  }
  return null;
}
