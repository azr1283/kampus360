import 'package:flutter/material.dart';

import 'tema.dart';

// ORTAK ÇEKİRDEK — Ortak widget'lar
// Birçok ekranda tekrar eden küçük tasarım parçaları burada.
// Böylece aynı butonu, aynı kartı her ekranda baştan yazmıyoruz ve
// bütün ekranlar aynı görünüyor (tasarım bütünlüğü).

// 1) Sol üstteki siyah geri dönüş butonu
class GeriButonu extends StatelessWidget {
  const GeriButonu({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // Dokununca bir önceki ekrana döner
      onTap: () => Navigator.pop(context),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Renkler.siyah,
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(Icons.undo, color: Colors.white, size: 20),
      ),
    );
  }
}

// 2) Ekranın ortasındaki kalın, büyük harfli başlık (ör. "KULÜPLER")
class SayfaBasligi extends StatelessWidget {
  final String baslik;
  final String? altBaslik; // ? işareti: bu değer verilmeyebilir (null olabilir)

  const SayfaBasligi({super.key, required this.baslik, this.altBaslik});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          baslik,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: Renkler.siyah,
            // Tasarımdaki hafif gölge
            shadows: [
              Shadow(color: Colors.black26, offset: Offset(0, 2), blurRadius: 3),
            ],
          ),
        ),
        // Alt başlık sadece verilmişse gösterilir
        if (altBaslik != null)
          Text(
            altBaslik!,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: Renkler.yaziGrisi),
          ),
      ],
    );
  }
}

// 3) Gri, yuvarlak kenarlı arama kutusu
class AramaKutusu extends StatelessWidget {
  final String ipucu; // kutu boşken görünen gri yazı
  final void Function(String) aramaDegisti; // her harf yazıldığında çalışır

  const AramaKutusu({super.key, required this.ipucu, required this.aramaDegisti});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Renkler.gri,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, size: 20, color: Renkler.siyah),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              onChanged: aramaDegisti,
              style: const TextStyle(fontSize: 14),
              decoration: InputDecoration(
                hintText: ipucu,
                hintStyle: const TextStyle(fontSize: 13, color: Renkler.yaziGrisi),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 4) Filtre çipi: seçiliyse siyah, değilse gri görünür (ör. "TÜMÜ", "SPOR")
class FiltreCipi extends StatelessWidget {
  final String yazi;
  final bool secili;
  final void Function() tiklandi;

  const FiltreCipi({
    super.key,
    required this.yazi,
    required this.secili,
    required this.tiklandi,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: tiklandi,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: secili ? Renkler.siyah : Renkler.gri,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          yazi,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: secili ? Colors.white : Renkler.siyah,
          ),
        ),
      ),
    );
  }
}

// 5) Siyah, oval ana buton (ör. "GİRİŞ YAP", "BAŞVUR", "YAYIMLA")
class SiyahButon extends StatelessWidget {
  final String yazi;
  // Fonksiyon null verilirse buton pasif (gri) görünür
  final void Function()? tiklandi;

  const SiyahButon({super.key, required this.yazi, required this.tiklandi});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, // bulunduğu alanın tamamı kadar geniş
      height: 50,
      child: ElevatedButton(
        onPressed: tiklandi,
        style: ElevatedButton.styleFrom(
          backgroundColor: Renkler.siyah,
          foregroundColor: Colors.white,
          shape: const StadiumBorder(), // iki ucu yuvarlak buton
        ),
        child: Text(yazi, style: const TextStyle(fontSize: 15, letterSpacing: 0.5)),
      ),
    );
  }
}

// 6) Beyaz, siyah çerçeveli ikinci buton (ör. "REDDET", "KATILIMCI LİSTESİ")
class CerceveliButon extends StatelessWidget {
  final String yazi;
  final void Function() tiklandi;

  const CerceveliButon({super.key, required this.yazi, required this.tiklandi});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: OutlinedButton(
        onPressed: tiklandi,
        style: OutlinedButton.styleFrom(
          foregroundColor: Renkler.siyah,
          side: const BorderSide(color: Renkler.siyah, width: 1.5),
          shape: const StadiumBorder(),
        ),
        child: Text(yazi, style: const TextStyle(fontSize: 14)),
      ),
    );
  }
}

// 7) Üstte küçük etiket, altında gri oval giriş alanı olan form alanı
class FormAlani extends StatelessWidget {
  final String etiket; // alanın üstündeki yazı
  final String ipucu; // alan boşken içinde görünen gri yazı
  final TextEditingController kontrolcu; // alana yazılan metni tutar
  final String? Function(String?)? dogrulayici; // hata kontrolü yapan fonksiyon
  final TextInputType klavyeTipi; // sayı klavyesi, e-posta klavyesi vb.
  final bool gizli; // şifre alanıysa yazılanlar nokta olarak görünür
  final int satirSayisi; // açıklama alanları için birden fazla satır

  const FormAlani({
    super.key,
    required this.etiket,
    required this.kontrolcu,
    this.ipucu = '',
    this.dogrulayici,
    this.klavyeTipi = TextInputType.text,
    this.gizli = false,
    this.satirSayisi = 1,
  });

  @override
  Widget build(BuildContext context) {
    // Tek satırlı alanlar tam oval, çok satırlılar daha az yuvarlak
    double kose = satirSayisi > 1 ? 14 : 30;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(etiket, style: const TextStyle(fontSize: 13, color: Renkler.siyah)),
          const SizedBox(height: 4),
          TextFormField(
            controller: kontrolcu,
            validator: dogrulayici,
            keyboardType: klavyeTipi,
            obscureText: gizli,
            maxLines: satirSayisi,
            decoration: InputDecoration(
              hintText: ipucu,
              hintStyle: const TextStyle(color: Renkler.yaziGrisi, fontSize: 13),
              filled: true,
              fillColor: Renkler.gri,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
              // Normal hâlde çerçeve yok
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(kose),
                borderSide: BorderSide.none,
              ),
              // Hata varsa kırmızı çerçeve (tasarımdaki öğrenci no örneği)
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(kose),
                borderSide: const BorderSide(color: Renkler.kirmizi, width: 1.5),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(kose),
                borderSide: const BorderSide(color: Renkler.kirmizi, width: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 8) Durum rozeti (ör. yeşil "KABUL EDİLDİ", sarı "BEKLEMEDE", siyah "RESMİ")
class DurumRozeti extends StatelessWidget {
  final String yazi;
  final Color renk;

  const DurumRozeti({super.key, required this.yazi, required this.renk});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: renk,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        yazi,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          // Sarı zeminde siyah yazı, diğerlerinde beyaz yazı daha okunaklı
          color: renk == Renkler.sari ? Renkler.siyah : Colors.white,
        ),
      ),
    );
  }
}

// 9) Kart resimleri: renkli kutu içinde ikon (kulüp logosu, etkinlik afişi yerine)
class ResimKutusu extends StatelessWidget {
  final IconData ikon;
  final Color arkaPlanRengi;
  final Color ikonRengi;
  final double genislik;

  const ResimKutusu({
    super.key,
    required this.ikon,
    required this.arkaPlanRengi,
    required this.ikonRengi,
    this.genislik = 80,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: genislik,
      height: genislik * 0.75, // en-boy oranı 4:3
      decoration: BoxDecoration(
        color: arkaPlanRengi,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Renkler.siyah, width: 1),
      ),
      child: Icon(ikon, color: ikonRengi, size: genislik * 0.42),
    );
  }
}

// 10) Bölüm başlığı: solda kalın başlık, sağda isteğe bağlı küçük bağlantı
// (ör. "YAKLAŞAN ETKİNLİKLER ............ tümü")
class BolumBasligi extends StatelessWidget {
  final String yazi;
  final String? sagYazi;
  final void Function()? sagaTiklandi;

  const BolumBasligi({super.key, required this.yazi, this.sagYazi, this.sagaTiklandi});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              yazi,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
            ),
          ),
          if (sagYazi != null)
            GestureDetector(
              onTap: sagaTiklandi,
              child: Text(
                sagYazi!,
                style: const TextStyle(fontSize: 12, color: Renkler.yaziGrisi),
              ),
            ),
        ],
      ),
    );
  }
}

// 11) Detay sayfalarındaki ikonlu bilgi satırı (ör. saat ikonu + "6 ARALIK 2026, 08:30")
class BilgiSatiri extends StatelessWidget {
  final IconData ikon;
  final String yazi;

  const BilgiSatiri({super.key, required this.ikon, required this.yazi});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(ikon, size: 22, color: Renkler.siyah),
          const SizedBox(width: 16),
          Expanded(child: Text(yazi, style: const TextStyle(fontSize: 13))),
        ],
      ),
    );
  }
}

// 12) Detay sayfalarının üstündeki büyük renkli alan (kulüp, etkinlik, duyuru detayı)
class DetayBasligi extends StatelessWidget {
  final IconData ikon;
  final Color arkaPlanRengi;
  final Color ikonRengi;
  final String baslik;

  const DetayBasligi({
    super.key,
    required this.ikon,
    required this.arkaPlanRengi,
    required this.ikonRengi,
    required this.baslik,
  });

  @override
  Widget build(BuildContext context) {
    // Telefonun üstündeki durum çubuğunun (saat, pil) yüksekliği
    double ustBosluk = MediaQuery.of(context).padding.top;

    // Stack: widget'ları üst üste koyar (arka plan, başlık, geri butonu)
    return SizedBox(
      height: 230 + ustBosluk,
      child: Stack(
        children: [
          // Katman 1: renkli arka plan ve ortada büyük ikon
          Container(
            width: double.infinity,
            color: arkaPlanRengi,
            padding: EdgeInsets.only(top: ustBosluk),
            alignment: const Alignment(0, -0.3),
            child: Icon(ikon, size: 110, color: ikonRengi),
          ),
          // Katman 2: alttan koyulaşan geçiş ve beyaz başlık
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 36, 16, 18),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black87],
                ),
              ),
              child: Text(
                baslik,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          // Katman 3: sol üstte geri butonu
          Positioned(top: ustBosluk + 12, left: 16, child: const GeriButonu()),
        ],
      ),
    );
  }
}

// Ekranın altında kısa bilgi mesajı (SnackBar) göstermek için kısa yol
void mesajGoster(BuildContext context, String mesaj) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(mesaj)));
}
