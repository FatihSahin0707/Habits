import 'package:fth/models/hobi.dart';
import 'package:fth/services/services.dart';
import 'package:fth/utils/today.dart';
import 'package:material_ui/material_ui.dart';
import 'package:fth/screens/add_habit_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Hobi> hobiler = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    hobilerYukle();
  }

  Future<void> hobilerYukle() async {
    final sonuc = await hobiRepo.hobilerGetir();
    setState(() {
      hobiler = sonuc;
      loading = false;
    });
  }

  Future<void> isaretle(Hobi hobi) async {
    await hobiRepo.isaretle(hobi);
    await hobilerYukle();
  }

  Future<void> sil(String id) async {
    await hobiRepo.hobiSil(id);
    await hobilerYukle();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Alışkanlıklarım")),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          // Ekleme ekranına git ve kapanana kadar bekle
          final eklendi = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddHabitScreen()),
          );
          // Ekleme yapıldıysa listeyi yenile
          if (eklendi == true) {
            hobilerYukle();
          }
        },
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : hobiler.isEmpty
          ? const Center(child: Text("Henüz Alışkanlık yok. + ile ekle."))
          : ListView.builder(
              itemCount: hobiler.length,
              itemBuilder: (context, index) {
                final hobi = hobiler[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  child: Padding(
                    padding: EdgeInsetsGeometry.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Checkbox(
                              value: hobi.bugunIsaretlendiMi(todayToString()),
                              onChanged: (_) => isaretle(hobi),
                            ),
                            Expanded(child: Text(hobi.baslik)),
                            IconButton(
                              onPressed: () => sil(hobi.id),
                              icon: const Icon(Icons.delete_outline),
                            ),
                          ],
                        ),
                        Text(
                          '${hobi.tamamlananGunSayisi} / ${hobi.hedefGunSayisi} gün',
                        ),
                        const SizedBox(height: 6),
                        LinearProgressIndicator(value: hobi.ilerme),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
