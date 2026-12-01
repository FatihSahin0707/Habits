class Hobi {
  String id;
  String baslik;
  int hedefGunSayisi;
  int tamamlananGunSayisi;
  String sonIsaretlenenTarih;

  Hobi({
    required String this.id,
    required String this.baslik,
    int this.hedefGunSayisi = 7,
    int this.tamamlananGunSayisi = 0,
    String this.sonIsaretlenenTarih = '',
  });

  double get ilerme {
    double ilerleme = tamamlananGunSayisi / hedefGunSayisi;

    if (ilerleme > 1) ilerleme = 1;

    return ilerleme;
  }

  bool bugunIsaretlendiMi(String bugun) {
    if (this.sonIsaretlenenTarih == bugun)
      return true;
    else
      return false;
  }
}
