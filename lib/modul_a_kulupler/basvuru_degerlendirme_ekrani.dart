import 'package:flutter/material.dart';

import '../modul_c_katilim/katilim_verileri.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/tema.dart';
import 'kulup_verileri.dart';

// EKRAN 4b — BAŞVURU DEĞERLENDİRME VE ÜYE LİSTESİ (Modül A, kulüp yöneticisi)
// Yönetici bekleyen başvuruları kabul/ret eder ve kulübün üyelerini görür.
class BasvuruDegerlendirmeEkrani extends StatefulWidget {
  final Kulup kulup;

  const BasvuruDegerlendirmeEkrani({super.key, required this.kulup});

  @override
  State<BasvuruDegerlendirmeEkrani> createState() => _BasvuruDegerlendirmeEkraniState();
}

class _BasvuruDegerlendirmeEkraniState extends State<BasvuruDegerlendirmeEkrani> {
  // KABUL ET / REDDET butonları bu fonksiyonu çağırır
  void _kararVer(Basvuru basvuru, bool kabulEdildi) {
    setState(() {
      if (kabulEdildi) {
        basvuru.durum = durumKabul;
        widget.kulup.uyeler.add(basvuru.adSoyad); // üye listesine ekle
        widget.kulup.uyeSayisi++; // üye sayısını 1 artır
      } else {
        basvuru.durum = durumRet;
      }
    });

    // Öğrenciye uygulama içi bildirim gönder (Modül C'nin bildirim listesine)
    bildirimler.insert(
      0,
      Bildirim(
        baslik: kabulEdildi ? 'Başvurun kabul edildi' : 'Başvurun reddedildi',
        aciklama: '${widget.kulup.ad}: ${basvuru.adSoyad}',
        zaman: 'şimdi',
        ikon: kabulEdildi ? Icons.check_circle : Icons.cancel,
        tur: 'basvuru',
      ),
    );
    mesajGoster(context, '${basvuru.adSoyad}: ${basvuru.durum}');
  }

  @override
  Widget build(BuildContext context) {
    // Bu kulübe gelen ve hâlâ beklemede olan başvurular
    List<Basvuru> bekleyenler = [];
    for (Basvuru basvuru in basvurular) {
      if (basvuru.kulupAdi == widget.kulup.ad && basvuru.durum == durumBeklemede) {
        bekleyenler.add(basvuru);
      }
    }

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const GeriButonu(),
              const SizedBox(height: 12),
              Center(
                child: SayfaBasligi(baslik: 'BAŞVURULAR', altBaslik: widget.kulup.ad),
              ),
              BolumBasligi(yazi: 'BEKLEYEN BAŞVURULAR (${bekleyenler.length})'),
              if (bekleyenler.isEmpty)
                const Text('Bekleyen başvuru yok', style: TextStyle(fontSize: 12)),
              for (Basvuru basvuru in bekleyenler)
                Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Renkler.gri,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        basvuru.adSoyad,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                      ),
                      Text(
                        '${basvuru.bolum} · No: ${basvuru.ogrenciNo}',
                        style: const TextStyle(fontSize: 11),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '"${basvuru.neden}"',
                        style: const TextStyle(fontSize: 12, color: Renkler.yaziGrisi),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: SiyahButon(
                              yazi: 'KABUL ET',
                              tiklandi: () => _kararVer(basvuru, true),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: CerceveliButon(
                              yazi: 'REDDET',
                              tiklandi: () => _kararVer(basvuru, false),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              BolumBasligi(yazi: 'ÜYE LİSTESİ (TOPLAM ${widget.kulup.uyeSayisi})'),
              for (String uye in widget.kulup.uyeler)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      // Yuvarlak avatar: ismin ilk harfi
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: Renkler.siyah,
                        child: Text(
                          uye[0],
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(uye, style: const TextStyle(fontSize: 14)),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
