import 'package:flutter/material.dart';

import '../modul_c_katilim/katilim_formu_ekrani.dart';
import '../modul_c_katilim/katilim_verileri.dart';
import '../modul_c_katilim/katilimci_listesi_ekrani.dart';
import '../ortak/kullanici.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/tema.dart';
import '../ortak/yardimcilar.dart';
import 'etkinlik_verileri.dart';

// EKRAN 6b — ETKİNLİK DETAYI (Modül B)
// Afiş, tarih-saat, yer, kontenjan ve "KATILIYORUM" butonu gösterilir.
class EtkinlikDetayEkrani extends StatefulWidget {
  final Etkinlik etkinlik; // hangi etkinliğin detayı gösterilecek

  const EtkinlikDetayEkrani({super.key, required this.etkinlik});

  @override
  State<EtkinlikDetayEkrani> createState() => _EtkinlikDetayEkraniState();
}

class _EtkinlikDetayEkraniState extends State<EtkinlikDetayEkrani> {
  // "KATILIYORUM" butonu: Modül C'nin katılım formunu açar
  Future<void> _katiliyorumTiklandi() async {
    // Aynı etkinliğe ikinci kez katılım bildirilmesin
    if (katilimVarMi(widget.etkinlik, aktifKullanici!.eposta)) {
      mesajGoster(context, 'Bu etkinliğe zaten katılım bildirdin. Durumun Bildirimler sekmesinde.');
      return;
    }
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => KatilimFormuEkrani(etkinlik: widget.etkinlik),
      ),
    );
    setState(() {}); // katılımcı sayısı değişmiş olabilir, ekranı yenile
  }

  @override
  Widget build(BuildContext context) {
    Etkinlik etkinlik = widget.etkinlik; // kısa isimle kullanmak için
    bool gecmis = !yaklasanMi(etkinlik, bugun);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Üstteki büyük afiş alanı (ortak widget)
            DetayBasligi(
              ikon: etkinlik.ikon,
              arkaPlanRengi: etkinlik.renk,
              ikonRengi: etkinlik.ikonRengi,
              baslik: turkceBuyukHarf(etkinlik.ad),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BilgiSatiri(
                    ikon: Icons.access_time_filled,
                    yazi: '${turkceBuyukHarf(tarihYazisi(etkinlik.tarih))}, '
                        '${saatYazisi(etkinlik.tarih)}',
                  ),
                  BilgiSatiri(ikon: Icons.location_on, yazi: turkceBuyukHarf(etkinlik.yer)),
                  BilgiSatiri(
                    ikon: Icons.groups,
                    yazi: 'KONTENJAN: ${etkinlik.kontenjan} '
                        '(KATILIM ${etkinlik.katilimciSayisi})',
                  ),
                  const SizedBox(height: 12),
                  Text(etkinlik.aciklama, style: const TextStyle(fontSize: 13, height: 1.4)),
                  const SizedBox(height: 12),
                  Text(
                    'Düzenleyen: ${etkinlik.duzenleyen}',
                    style: const TextStyle(fontSize: 11, color: Renkler.yaziGrisi),
                  ),
                  const SizedBox(height: 36),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Column(
                      children: [
                        // Geçmiş etkinlikte buton pasif olur (tiklandi: null)
                        SiyahButon(
                          yazi: gecmis ? 'ETKİNLİK SONA ERDİ' : 'KATILIYORUM',
                          tiklandi: gecmis ? null : _katiliyorumTiklandi,
                        ),
                        // Yöneticiler katılımcı listesini görebilir (Modül C)
                        if (yoneticiMi()) ...[
                          const SizedBox(height: 12),
                          CerceveliButon(
                            yazi: 'KATILIMCI LİSTESİ',
                            tiklandi: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      KatilimciListesiEkrani(etkinlik: etkinlik),
                                ),
                              );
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
