// ORTAK ÇEKİRDEK — Kullanıcı modeli ve örnek (mock) kullanıcılar
// Şu an gerçek veritabanı (Firebase) yok. Kullanıcılar bu dosyadaki listede tutulur.
// Uygulama kapanınca listeye eklenenler silinir (kalıcı değildir).

// Kullanıcı rolleri. Rol, kullanıcının hangi butonları göreceğini belirler.
const String rolOgrenci = 'Öğrenci';
const String rolKulupYoneticisi = 'Kulüp Yöneticisi';
const String rolAdmin = 'Admin';

// Bir kullanıcının bilgilerini tutan sınıf (model)
class Kullanici {
  String adSoyad;
  String ogrenciNo;
  String eposta;
  String sifre;
  String rol;

  Kullanici({
    required this.adSoyad,
    required this.ogrenciNo,
    required this.eposta,
    required this.sifre,
    required this.rol,
  });
}

// Örnek kullanıcılar. Giriş ekranında bu hesaplarla giriş yapılabilir.
// (Öğrenci numaraları gerçek değildir, sadece örnektir.)
List<Kullanici> kullanicilar = [
  Kullanici(
    adSoyad: 'Deniz Yaman',
    ogrenciNo: '100000001',
    eposta: 'ogrenci@kampus360.edu.tr',
    sifre: '123456',
    rol: rolOgrenci,
  ),
  Kullanici(
    adSoyad: 'Mert Aydın',
    ogrenciNo: '100000002',
    eposta: 'yonetici@kampus360.edu.tr',
    sifre: '123456',
    rol: rolKulupYoneticisi,
  ),
  Kullanici(
    adSoyad: 'Öğrenci İşleri',
    ogrenciNo: '100000003',
    eposta: 'admin@kampus360.edu.tr',
    sifre: '123456',
    rol: rolAdmin,
  ),
  Kullanici(
    adSoyad: 'Elif Kaya',
    ogrenciNo: '100000004',
    eposta: 'elif@kampus360.edu.tr',
    sifre: '123456',
    rol: rolOgrenci,
  ),
  Kullanici(
    adSoyad: 'Can Demir',
    ogrenciNo: '100000005',
    eposta: 'can@kampus360.edu.tr',
    sifre: '123456',
    rol: rolOgrenci,
  ),
];

// Şu an giriş yapmış kullanıcı. Giriş ekranında doldurulur,
// diğer ekranlar "kim giriş yaptı?" sorusunun cevabını buradan okur.
Kullanici? aktifKullanici;

// E-posta ve şifresi eşleşen kullanıcıyı bulur. Bulamazsa null döndürür.
Kullanici? girisKontrol(String eposta, String sifre) {
  for (Kullanici kullanici in kullanicilar) {
    if (kullanici.eposta == eposta && kullanici.sifre == sifre) {
      return kullanici;
    }
  }
  return null;
}

// Bu e-posta ile daha önce kayıt olunmuş mu?
bool epostaKayitliMi(String eposta) {
  for (Kullanici kullanici in kullanicilar) {
    if (kullanici.eposta == eposta) {
      return true;
    }
  }
  return false;
}

// Yönetici butonlarını göstermek/gizlemek için kısa fonksiyonlar
bool yoneticiMi() {
  // Öğrenci dışındaki herkes (kulüp yöneticisi ve admin) yönetici sayılır
  return aktifKullanici != null && aktifKullanici!.rol != rolOgrenci;
}

bool adminMi() {
  return aktifKullanici != null && aktifKullanici!.rol == rolAdmin;
}
