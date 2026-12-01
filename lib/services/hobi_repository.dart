import 'package:fth/models/hobi.dart';

abstract class HobiRepository {
  //Future asenkron method kullanımı için lazım.
  //List primitive veri tipi olan array'in gelişmiş halidir.
  Future<List<Hobi>> hobilerGetir();

  //void method bir şey dönmeyecekse kullanılır.
  Future<void> hobiEkle(Hobi hobi);
  Future<void> isaretle(Hobi hobi);
  Future<void> hobiSil(String id);
}
