class Armada {
  String? kodearmada;
  String? namaarmada;
  double? tarifperhari;
  int? jumlahunit;

  Armada({
    this.kodearmada,
    this.namaarmada,
    this.tarifperhari,
    this.jumlahunit,
  });

  void cetakarmada() {
    print("Kode : $kodearmada || Armada : $namaarmada || Tarif/Hari : $tarifperhari || Unit : $jumlahunit");
  }
}