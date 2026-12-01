import 'package:fth/models/hobi.dart';
import 'package:fth/services/services.dart';
import 'package:material_ui/material_ui.dart';

class AddHabitScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _AddHabitScreenState();
}

class _AddHabitScreenState extends State<AddHabitScreen> {
  // TextField'lara yazılan metni okumak için controller kullanıyoruz.
  final baslikController = TextEditingController();
  final hedefController = TextEditingController(text: '7');

  @override
  void dispose() {
    // Ekran kapanınca controller'ları temizliyoruz (bellek sızıntısı olmasın).
    baslikController.dispose();
    hedefController.dispose();
    super.dispose();
  }
  // Adım 2 ve 3 buraya gelecek.
  Future<void> kaydet() async {
    final baslik = baslikController.text.trim();
    if (baslik.isEmpty) return; // Başlık boşsa kaydetme

    // Sayı girilmezse veya yanlış girilirse 7 kabul et
    var hedef = int.tryParse(hedefController.text) ?? 7;
    if (hedef < 1) hedef = 7;

    await hobiRepo.hobiEkle(
      Hobi(
        id: DateTime.now().millisecondsSinceEpoch.toString(), // benzersiz id
        baslik: baslik,
        hedefGunSayisi: hedef,
      ),
    );

    // Kaydederken ekran kapandıysa context artık geçersizdir, devam etme
    if (!mounted) return;

    // true döndürerek ana sayfaya "ekleme yapıldı" bilgisini veriyoruz
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Yeni Alışkanlık")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: baslikController,
              decoration: const InputDecoration(labelText: "Başlık"),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: hedefController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Hedef gün sayısı"),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: kaydet,
              child: const Text("Kaydet"),
            ),
          ],
        ),
      ),
    );
  }   
}