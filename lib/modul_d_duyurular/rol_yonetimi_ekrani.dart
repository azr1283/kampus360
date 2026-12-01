import 'package:flutter/material.dart';

import '../ortak/kullanici.dart';
import '../ortak/ortak_widgetlar.dart';
import '../ortak/tema.dart';

// EKRAN 8e — ROL YÖNETİMİ (Modül D, admin)
// Admin, kullanıcıların rolünü açılır listeden (DropdownButton) değiştirir.
class RolYonetimiEkrani extends StatefulWidget {
  const RolYonetimiEkrani({super.key});

  @override
  State<RolYonetimiEkrani> createState() => _RolYonetimiEkraniState();
}

class _RolYonetimiEkraniState extends State<RolYonetimiEkrani> {
  final List<String> _roller = [rolOgrenci, rolKulupYoneticisi, rolAdmin];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const GeriButonu(),
              const SizedBox(height: 12),
              const Center(
                child: SayfaBasligi(
                  baslik: 'ROL YÖNETİMİ',
                  altBaslik: 'Rolü değiştirmek için listeden seç',
                ),
              ),
              const SizedBox(height: 16),
              for (Kullanici kullanici in kullanicilar)
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Renkler.gri,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: Renkler.siyah,
                        child: Text(
                          kullanici.adSoyad[0],
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              kullanici.adSoyad,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                            ),
                            Text(
                              kullanici.eposta,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 10, color: Renkler.yaziGrisi),
                            ),
                            // Açılır liste: seçilen rol kullanıcının yeni rolü olur
                            DropdownButton<String>(
                              value: kullanici.rol,
                              isDense: true,
                              isExpanded: true, // dar ekranda taşmasın, satıra sığsın
                              underline: const SizedBox(), // alttaki çizgiyi gizle
                              style: const TextStyle(
                                fontSize: 12,
                                color: Renkler.siyah,
                                fontWeight: FontWeight.bold,
                              ),
                              items: [
                                for (String rol in _roller)
                                  DropdownMenuItem(value: rol, child: Text(rol)),
                              ],
                              onChanged: (yeniRol) {
                                setState(() {
                                  kullanici.rol = yeniRol!;
                                });
                                mesajGoster(context, '${kullanici.adSoyad}: $yeniRol');
                              },
                            ),
                          ],
                        ),
                      ),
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
