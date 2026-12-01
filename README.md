# Kampüs360

**Kampüs360**, üniversite kulüplerini, etkinlikleri ve resmî duyuruları tek bir mobil akışta toplayan bir Flutter uygulamasıdır.
KBU207 Mobil Uygulama Geliştirme dersi (2026–2027 Güz) dört kişilik grup projesidir.

Öğrenci kulüpleri keşfeder, üyelik başvurusu yapar ve etkinliklere katılım bildirir. Kulüp yöneticisi başvuruları, üyeleri ve katılımcıları uygulama içinden yönetir. Üniversite de resmî duyurularını aynı yerden yayımlar.

## Ekip ve modüller

| Öğrenci | Modül | Ekranlar |
|---|---|---|
| Grup birlikte | Ortak Çekirdek | Giriş, Kayıt, Kampüs Akışı, alt menü |
| Azra Sağman | Modül A – Kulüpler ve Üyelik | Kulüpler, Kulüp Detayı, Üyelik Başvurusu ve Durum, Başvuru Değerlendirme |
| Eda Nur Çevik | Modül B – Etkinlik ve Gezi | Etkinlikler, Etkinlik Detayı, Etkinlik/Gezi Oluştur, Afiş Kaynağı Seç |
| Yunus Emre Koçak | Modül C – Katılım ve Bildirimler | Bildirimler, Katılım Bildirim Formu, Katılımcı Listesi |
| Yavuz Akkoç | Modül D – Resmî Duyurular ve Yönetim | Duyurular/Yönetim (resmî, kulüp ve uygulama duyuruları), Duyuru Detayı, Duyuru Yayımla, Kulüp Doğrulama, Rol Yönetimi |

## Ekran görüntüleri

| Giriş | Kampüs Akışı | Kulüpler | Etkinlik Detayı | Bildirimler | Duyurular |
|---|---|---|---|---|---|
| ![](docs/ekran_goruntuleri/01_giris.png) | ![](docs/ekran_goruntuleri/03_kampus_akisi.png) | ![](docs/ekran_goruntuleri/04_kulupler.png) | ![](docs/ekran_goruntuleri/09_etkinlik_detay.png) | ![](docs/ekran_goruntuleri/12_bildirimler.png) | ![](docs/ekran_goruntuleri/15_duyurular.png) |

Bütün ekranların görüntüleri `docs/ekran_goruntuleri` klasöründe.

## Kurulum ve çalıştırma

**Gerekenler:** Flutter SDK (test edilen sürüm 3.50.1), Android Studio ve Flutter/Dart eklentileri, bir Android emülatörü veya telefon.

1. Projeyi indir ve klasöre gir:
   ```bash
   git clone <bu deponun adresi>
   cd kampus360
   ```
2. Paketleri yükle:
   ```bash
   flutter pub get
   ```
3. Emülatörü aç ve uygulamayı çalıştır:
   ```bash
   flutter run
   ```
   Android Studio ile: **File → Open** ile `kampus360` klasörünü aç, üstten emülatörü seç ve yeşil **Run** (▶) butonuna bas.

Emülatör yoksa tarayıcıda da açılabilir: `flutter run -d chrome`.

> **Önemli (Windows):** Projeyi yolunda Türkçe karakter (ü, ş, ğ, ı…) veya “–” işareti olan bir klasörde çalıştırma. Flutter'ın Android derlemesi bu durumda “Unable to read file … app.dill” hatası verir. Projeyi örneğin `C:\projeler\kampus360` gibi bir klasöre kopyalayıp oradan aç.

**Eski bir Flutter sürümünde Android derleme hatası alınırsa:** proje klasöründe `flutter create --platforms android .` komutunu çalıştır. Bu komut `lib` klasörüne dokunmaz, sadece Android ayarlarını bilgisayardaki Flutter sürümüne göre yeniden oluşturur.

## Deneme hesapları

Şifre hepsinde `123456`.

| E-posta | Rol | Girişte açılan sekme |
|---|---|---|
| ogrenci@kampus360.edu.tr | Öğrenci | Akış |
| yonetici@kampus360.edu.tr | Kulüp Yöneticisi | Etkinlikler (+ butonu, başvuru değerlendirme, katılımcı listesi) |
| admin@kampus360.edu.tr | Admin | Duyurular (duyuru yayımlama, kulüp doğrulama, rol yönetimi) |

Kayıt ekranından yeni hesap da açılabilir. Bu hesap uygulama açık kaldığı sürece geçerlidir.

## Klasör yapısı

```
lib/
├── main.dart                    Uygulamanın başlangıcı
├── ortak/                       Ortak Çekirdek (grup)
│   ├── tema.dart                Renkler ve tema
│   ├── yardimcilar.dart         Türkçe büyük harf, tarih yazısı, form kontrolleri
│   ├── ortak_widgetlar.dart     Butonlar, form alanı, kart parçaları
│   ├── kullanici.dart           Kullanıcı modeli ve örnek kullanıcılar
│   ├── giris_ekrani.dart        Ekran 1a
│   ├── kayit_ekrani.dart        Ekran 1b
│   ├── ana_ekran.dart           Alt menülü ana ekran
│   └── kampus_akisi_ekrani.dart Ekran 2
├── modul_a_kulupler/            Modül A – Azra Sağman
├── modul_b_etkinlikler/         Modül B – Eda Nur Çevik
├── modul_c_katilim/             Modül C – Yunus Emre Koçak
└── modul_d_duyurular/           Modül D – Yavuz Akkoç
test/
├── kurallar_test.dart           Kontenjan, tarih ve form kuralları (birim testleri)
└── ekran_testleri_test.dart     Ekran geçişleri ve 3 telefon boyutunda taşma testleri
```

## Testler

```bash
flutter analyze   # kod kontrolü
flutter test      # 73 test
```

## Geliştirme durumu

Bu sürüm **ikinci ara rapor** sürümüdür: Figma tasarımındaki bütün ekranlar Flutter'a aktarıldı ve ekranlar arasındaki geçişler çalışıyor.
Veriler şimdilik örnek (mock) verilerdir ve uygulama kapanınca sıfırlanır.

Sonraki aşamalarda eklenecekler:

- Firebase Auth ile gerçek kayıt/giriş, Firestore ile kalıcı veri
- Provider ile durum yönetimi
- Afiş için gerçek kamera/galeri erişimi (`image_picker`)
- Animasyonlar ve rol bazlı yetki kontrolünün sunucu tarafında yapılması

## Yapay zekâ kullanımı

Kullanım düzeyi: **3 – Orta** (öğretim elemanının güncel yönergesine göre). Yapay zekâ (Claude); ekran kodlarının üretilmesinde, ekran geçişlerinin kurulmasında, testlerin yazılmasında ve belgelerin hazırlanmasında kullanıldı.
