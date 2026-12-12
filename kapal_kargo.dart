import 'armada.dart';
import 'tarif_ekpedisi.dart';

class KapalKargo extends Armada with TarifEkspedisi {
  String? _rutepelayaran;

  get getrutepelayaran {
    return _rutepelayaran;
  }

  set setrutepelayaran(inputrute) {
    _rutepelayaran = inputrute;
  }

  KapalKargo({
    super.kodearmada,
    super.namaarmada,
    super.tarifperhari,
    super.jumlahunit,
    String? rutepelayaran,
  }) {
    _rutepelayaran = rutepelayaran;
  }

  @override
  void cetakarmada() {
    var totalsimulasi = hitungtotaltarif(tarifperhari ?? 0, 2, jumlahunit ?? 0);
    print("Kode : $kodearmada || Armada : $namaarmada [Kapal Kargo] || Tarif/Hari : $tarifperhari || Unit : $jumlahunit || Rute : $getrutepelayaran || Total Simulasi 2 Hari : $totalsimulasi");
  }
}