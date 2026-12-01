import 'package:flutter/material.dart';

import '../modul_b_etkinlikler/etkinlik_detay_ekrani.dart';
import '../modul_b_etkinlikler/etkinlik_verileri.dart';
import '../ortak/kullanici.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/tema.dart';
import '../ortak/yardimcilar.dart';
import 'basvuru_degerlendirme_ekrani.dart';
import 'kulup_verileri.dart';
import 'uyelik_basvurusu_ekrani.dart';

// EKRAN 3b — KULÜP DETAYI (Modül A)
// Kulüp bilgileri, kulübün etkinlikleri ve üyelik başvurusu butonu.
class KulupDetayEkrani extends StatefulWidget {
  final Kulup kulup;

  const KulupDetayEkrani({super.key, required this.kulup});

  @override
  State<KulupDetayEkrani> createState() => _KulupDetayEkraniState();
}

class _KulupDetayEkraniState extends State<KulupDetayEkrani> {
  @override
  Widget build(BuildContext context) {
    Kulup kulup = widget.kulup;

    // Bu kulübün düzenlediği etkinlikleri bul
    List<Etkinlik> kulubunEtkinlikleri = [];
    for (Etkinlik etkinlik in etkinlikler) {
      if (etkinlik.duzenleyen == kulup.ad) {
        kulubunEtkinlikleri.add(etkinlik);
      }
    }

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DetayBasligi(
              ikon: kulup.ikon,
              arkaPlanRengi: kulup.renk,
              ikonRengi: kulup.ikonRengi,
              baslik: turkceBuyukHarf(kulup.ad),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BilgiSatiri(
                    ikon: Icons.groups,
                    yazi: '${kulup.uyeSayisi} ÜYE · ${turkceBuyukHarf(kulup.kategori)}',
                  ),
                  BilgiSatiri(
                    ikon: Icons.calendar_month,
                    yazi: 'TOPLANTI: HER ${turkceBuyukHarf(kulup.toplanti)}',
                  ),
                  BilgiSatiri(ikon: Icons.location_on, yazi: turkceBuyukHarf(kulup.yer)),
                  const SizedBox(height: 10),
                  Text(kulup.aciklama, style: const TextStyle(fontSize: 13, height: 1.4)),
                  const BolumBasligi(yazi: 'KULÜBÜN ETKİNLİKLERİ'),
                  if (kulubunEtkinlikleri.isEmpty)
                    const Text('Henüz etkinlik yok', style: TextStyle(fontSize: 12)),
                  // Her etkinlik için küçük bir satır; dokununca etkinlik detayı açılır
                  for (Etkinlik etkinlik in kulubunEtkinlikleri)
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EtkinlikDetayEkrani(etkinlik: etkinlik),
                          ),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Renkler.gri,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            ResimKutusu(
                              ikon: etkinlik.ikon,
                              arkaPlanRengi: etkinlik.renk,
                              ikonRengi: etkinlik.ikonRengi,
                              genislik: 44,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    turkceBuyukHarf(etkinlik.ad),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  Text(
                                    '${tarihYazisi(etkinlik.tarih)} - ${saatYazisi(etkinlik.tarih)}',
                                    style: const TextStyle(fontSize: 11),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        SiyahButon(
                          yazi: 'ÜYELİK BAŞVURUSU YAP',
                          tiklandi: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => UyelikBasvurusuEkrani(kulup: kulup),
                              ),
                            );
                          },
                        ),
                        // Kulüp yöneticisi bekleyen başvuruları ve üyeleri görür
                        if (yoneticiMi()) ...[
                          const SizedBox(height: 12),
                          CerceveliButon(
                            yazi: 'BAŞVURULARI DEĞERLENDİR',
                            tiklandi: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      BasvuruDegerlendirmeEkrani(kulup: kulup),
                                ),
                              );
                              setState(() {}); // üye sayısı değişmiş olabilir
                            },
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
