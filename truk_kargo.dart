import 'armada.dart';
import 'tarif_ekpedisi.dart';



class TrukKargo extends Armada with TarifEkspedisi {
  int? _kapasitaston;

  get getkapasitaston {
    return _kapasitaston;
  }

  set setkapasitaston(inputkapasitas) {
    _kapasitaston = inputkapasitas;
  }

  TrukKargo({
    super.kodearmada,
    super.namaarmada,
    super.tarifperhari,
    super.jumlahunit,
    int? kapasitaston,
  }) {
    _kapasitaston = kapasitaston;
  }

  @override
  void cetakarmada() {
    var totalsimulasi = hitungtotaltarif(tarifperhari ?? 0, 2, jumlahunit ?? 0);
    print("Kode : $kodearmada || Armada : $namaarmada [Truk Kargo] || Tarif/Hari : $tarifperhari || Unit : $jumlahunit || Kapasitas : $getkapasitaston Ton || Total Simulasi 2 Hari : $totalsimulasi");
  }
}