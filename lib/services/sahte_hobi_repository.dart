import 'package:fth/models/hobi.dart';
import 'package:fth/services/hobi_repository.dart';
import 'package:fth/utils/today.dart';

class SahteHobiRepository implements HobiRepository {
  List<Hobi> hobiler = [
    Hobi(
      id: '1',
      baslik: 'Kitap Oku',
      hedefGunSayisi: 30,
      tamamlananGunSayisi: 10,
    ),
    Hobi(id: '2', baslik: 'Yüzme'),
    Hobi(id: '3', baslik: 'Kod Yazmak'),
  ];

  int nextId = 4;

  @override
  Future<void> hobiEkle(Hobi hobi) async {
    this.hobiler.add(hobi);
  }

  @override
  Future<void> hobiSil(String id) async {
    this.hobiler.removeWhere((hobi) => hobi.id == id);
  }

  @override
  Future<List<Hobi>> hobilerGetir() async {
    return List.from(hobiler);
  }

  @override
  Future<void> isaretle(Hobi hobi) async {
    if (hobi.sonIsaretlenenTarih == todayToString()) {
      hobi.sonIsaretlenenTarih = '';
      hobi.tamamlananGunSayisi--;
    } else {
      hobi.sonIsaretlenenTarih = todayToString();
      hobi.tamamlananGunSayisi++;
    }
  }
}
