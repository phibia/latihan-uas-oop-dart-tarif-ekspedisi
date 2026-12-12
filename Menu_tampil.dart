import 'dart:io';

import 'armada.dart';
import 'truk_kargo.dart';
import 'kapal_kargo.dart';

void main(){
  List<Armada> daftarwilayahA = [];
  List<Armada> daftarwilayahB = [];
  List<Armada> daftarwilayahC = [];
  List<Armada> daftarwilayahD = [];
  var pin = 999;
  var sistemjalan = false;

  void menukeluar_selesai(){
    exit(0);
  }

  void menuutama(){
    print("=========================================");
    print("      PT EKSPEDISI NUSANTARA LOGISTIK    ");
    print("=========================================");
    print("1. Tambah Data Armada");
    print("2. Lihat Kondisi Armada & Rekap Omzet");
    print("3. Cek Simulasi Tarif Ekspedisi");
    print("4. Hapus Data Armada");
    print("5. Keluar");
    print("=========================================");
    stdout.write("Pilih Opsi Menu Di Atas (1/2/3/4/5) = ");
    int pilihopsi = int.parse(stdin.readLineSync()!);

    switch(pilihopsi){
      case 1 :
        print("=========================================");
        print("         MENU OPSI TAMBAH ARMADA         ");
        print("=========================================");
        print("1. Tambah Armada di Wilayah A");
        print("2. Tambah Armada di Wilayah B");
        print("3. Tambah Armada di Wilayah C");
        print("4. Tambah Armada di Wilayah D");
        print("=========================================");
        stdout.write("Pilih Opsi Menu Di Atas (A/B/C/D) = ");
        var pilihwilayah = stdin.readLineSync()?.toUpperCase();

        if(pilihwilayah == 'A' || pilihwilayah == 'B' || pilihwilayah == 'C' || pilihwilayah == 'D'){
          print("Opsi Berhasil Masuk");
        }else{
          print("Masukkan Ulang Opsi Wilayah!!");
        }

        switch(pilihwilayah){
          case 'A' :
            print("Masukkan Kode Armada = ");
            var masukkode = stdin.readLineSync();

            print("Masukkan Nama Armada = ");
            var masuknama = stdin.readLineSync();

            print("Masukkan Tarif Per Hari = ");
            var masuktarif = double.parse(stdin.readLineSync()!);

            print("Jumlah Unit Armada = ");
            var masukunit = int.parse(stdin.readLineSync()!);

            print("Jenis Armada (1. Truk Kargo / 2. Kapal Kargo) = ");
            var jenisarmada = int.parse(stdin.readLineSync()!);

            if(jenisarmada == 1){
              print("Masukkan Kapasitas Muatan (Ton) = ");
              var kapTon = int.parse(stdin.readLineSync()!);
              daftarwilayahA.add(TrukKargo(kodearmada: masukkode, namaarmada: masuknama,
              tarifperhari: masuktarif, jumlahunit: masukunit, kapasitaston: kapTon));
            }else{
              print("Masukkan Rute Pelayaran = ");
              var inputRute = stdin.readLineSync();
              daftarwilayahA.add(KapalKargo(kodearmada: masukkode, namaarmada: masuknama,
              tarifperhari: masuktarif, jumlahunit: masukunit, rutepelayaran: inputRute));
            }

            print("Anda Sudah Memasukkan Armada di Wilayah A");
            break;

          case 'B' :
            print("Masukkan Kode Armada = ");
            var masukkode = stdin.readLineSync();

            print("Masukkan Nama Armada = ");
            var masuknama = stdin.readLineSync();

            print("Masukkan Tarif Per Hari = ");
            var masuktarif = double.parse(stdin.readLineSync()!);

            print("Jumlah Unit Armada = ");
            var masukunit = int.parse(stdin.readLineSync()!);

            print("Jenis Armada (1. Truk Kargo / 2. Kapal Kargo) = ");
            var jenisarmada = int.parse(stdin.readLineSync()!);

            if(jenisarmada == 1){
              print("Masukkan Kapasitas Muatan (Ton) = ");
              var kapTon = int.parse(stdin.readLineSync()!);
              daftarwilayahB.add(TrukKargo(kodearmada: masukkode, namaarmada: masuknama,
              tarifperhari: masuktarif, jumlahunit: masukunit, kapasitaston: kapTon));
            }else{
              print("Masukkan Rute Pelayaran = ");
              var inputRute = stdin.readLineSync();
              daftarwilayahB.add(KapalKargo(kodearmada: masukkode, namaarmada: masuknama,
              tarifperhari: masuktarif, jumlahunit: masukunit, rutepelayaran: inputRute));
            }

            print("Anda Sudah Memasukkan Armada di Wilayah B");
            break;

          case 'C' :
            print("Masukkan Kode Armada = ");
            var masukkode = stdin.readLineSync();

            print("Masukkan Nama Armada = ");
            var masuknama = stdin.readLineSync();

            print("Masukkan Tarif Per Hari = ");
            var masuktarif = double.parse(stdin.readLineSync()!);

            print("Jumlah Unit Armada = ");
            var masukunit = int.parse(stdin.readLineSync()!);

            print("Jenis Armada (1. Truk Kargo / 2. Kapal Kargo) = ");
            var jenisarmada = int.parse(stdin.readLineSync()!);

            if(jenisarmada == 1){
              print("Masukkan Kapasitas Muatan (Ton) = ");
              var kapTon = int.parse(stdin.readLineSync()!);
              daftarwilayahC.add(TrukKargo(kodearmada: masukkode, namaarmada: masuknama,
              tarifperhari: masuktarif, jumlahunit: masukunit, kapasitaston: kapTon));
            }else{
              print("Masukkan Rute Pelayaran = ");
              var inputRute = stdin.readLineSync();
              daftarwilayahC.add(KapalKargo(kodearmada: masukkode, namaarmada: masuknama,
              tarifperhari: masuktarif, jumlahunit: masukunit, rutepelayaran: inputRute));
            }

            print("Anda Sudah Memasukkan Armada di Wilayah C");
            break;

          case 'D' :
            print("Masukkan Kode Armada = ");
            var masukkode = stdin.readLineSync();

            print("Masukkan Nama Armada = ");
            var masuknama = stdin.readLineSync();

            print("Masukkan Tarif Per Hari = ");
            var masuktarif = double.parse(stdin.readLineSync()!);

            print("Jumlah Unit Armada = ");
            var masukunit = int.parse(stdin.readLineSync()!);

            print("Jenis Armada (1. Truk Kargo / 2. Kapal Kargo) = ");
            var jenisarmada = int.parse(stdin.readLineSync()!);

            if(jenisarmada == 1){
              print("Masukkan Kapasitas Muatan (Ton) = ");
              var kapTon = int.parse(stdin.readLineSync()!);
              daftarwilayahD.add(TrukKargo(kodearmada: masukkode, namaarmada: masuknama,
              tarifperhari: masuktarif, jumlahunit: masukunit, kapasitaston: kapTon));
            }else{
              print("Masukkan Rute Pelayaran = ");
              var inputRute = stdin.readLineSync();
              daftarwilayahD.add(KapalKargo(kodearmada: masukkode, namaarmada: masuknama,
              tarifperhari: masuktarif, jumlahunit: masukunit, rutepelayaran: inputRute));
            }

            print("Anda Sudah Memasukkan Armada di Wilayah D");
            break;
        }
        break;

      case 2:
        print("=========================================");
        print("       PENGECEKAN ARMADA TERSIMPAN       ");
        print("=========================================");
        print("1. Wilayah A");
        print("2. Wilayah B");
        print("3. Wilayah C");
        print("4. Wilayah D");
        print("Cek Wilayah yang Ingin Dikunjungi");
        print("=========================================");
        stdout.write("Pilih Wilayah (A/B/C/D) = ");
        var wilayahpengecekan = stdin.readLineSync()!.toUpperCase();

        if(wilayahpengecekan == 'A' || wilayahpengecekan == 'B' || wilayahpengecekan == 'C' || wilayahpengecekan == 'D'){
          print("Opsi Berhasil Masuk");
        }else{
          print("Masukkan Ulang Opsi Wilayah!!");
        }

        switch(wilayahpengecekan){
          case 'A':
            print("=========================================");
            print("        PENGECEKAN ARMADA WILAYAH-A      ");
            print("=========================================");

            if(daftarwilayahA.isEmpty){
              print("Armada yang Anda Masukkan Belum Tersimpan!!!");
            }else{
              var totalomzet = 0.0;
              for(int i = 0; i < daftarwilayahA.length; i++){
                stdout.write("${i + 1}. ");
                daftarwilayahA[i].cetakarmada();
                totalomzet = totalomzet + ((daftarwilayahA[i].tarifperhari ?? 0) * (daftarwilayahA[i].jumlahunit ?? 0));
              }
              print("Total Omzet Harian Wilayah A = $totalomzet");
            }
            print("=========================================");
            break;

          case 'B':
            print("=========================================");
            print("        PENGECEKAN ARMADA WILAYAH-B      ");
            print("=========================================");

            if(daftarwilayahB.isEmpty){
              print("Armada yang Anda Masukkan Belum Tersimpan!!!");
            }else{
              var totalomzet = 0.0;
              for(int i = 0; i < daftarwilayahB.length; i++){
                stdout.write("${i + 1}. ");
                daftarwilayahB[i].cetakarmada();
                totalomzet = totalomzet + ((daftarwilayahB[i].tarifperhari ?? 0) * (daftarwilayahB[i].jumlahunit ?? 0));
              }
              print("Total Omzet Harian Wilayah B = $totalomzet");
            }
            print("=========================================");
            break;

          case 'C':
            print("=========================================");
            print("        PENGECEKAN ARMADA WILAYAH-C      ");
            print("=========================================");

            if(daftarwilayahC.isEmpty){
              print("Armada yang Anda Masukkan Belum Tersimpan!!!");
            }else{
              var totalomzet = 0.0;
              for(int i = 0; i < daftarwilayahC.length; i++){
                stdout.write("${i + 1}. ");
                daftarwilayahC[i].cetakarmada();
                totalomzet = totalomzet + ((daftarwilayahC[i].tarifperhari ?? 0) * (daftarwilayahC[i].jumlahunit ?? 0));
              }
              print("Total Omzet Harian Wilayah C = $totalomzet");
            }
            print("=========================================");
            break;

          case 'D':
            print("=========================================");
            print("        PENGECEKAN ARMADA WILAYAH-D      ");
            print("=========================================");

            if(daftarwilayahD.isEmpty){
              print("Armada yang Anda Masukkan Belum Tersimpan!!!");
            }else{
              var totalomzet = 0.0;
              for(int i = 0; i < daftarwilayahD.length; i++){
                stdout.write("${i + 1}. ");
                daftarwilayahD[i].cetakarmada();
                totalomzet = totalomzet + ((daftarwilayahD[i].tarifperhari ?? 0) * (daftarwilayahD[i].jumlahunit ?? 0));
              }
              print("Total Omzet Harian Wilayah D = $totalomzet");
            }
            print("=========================================");
            break;
        }
        break;

      case 3:
        print("=========================================");
        print("      SIMULASI TARIF EKSPEDISI KARGO     ");
        print("=========================================");
        print("1. Tarif Truk Kargo");
        print("2. Tarif Kapal Kargo");
        print("=========================================");
        stdout.write("Pilih Jenis Armada (1/2) = ");
        var pilihtarif = int.parse(stdin.readLineSync()!);

        print("Masukkan Tarif Per Hari = ");
        var masuktarif = double.parse(stdin.readLineSync()!);

        print("Masukkan Lama Operasi (Hari) = ");
        var masukhari = int.parse(stdin.readLineSync()!);

        print("Masukkan Jumlah Unit = ");
        var masukunit = int.parse(stdin.readLineSync()!);

        if(pilihtarif == 1){
          var truk = TrukKargo();
          var totaltarif = truk.hitungtotaltarif(masuktarif, masukhari, masukunit);
          print("Total Tarif Truk Kargo ($masukhari Hari, $masukunit Unit) = $totaltarif");
        }else{
          var kapal = KapalKargo();
          var totaltarif = kapal.hitungtotaltarif(masuktarif, masukhari, masukunit);
          print("Total Tarif Kapal Kargo ($masukhari Hari, $masukunit Unit) = $totaltarif");
        }
        print("=========================================");
        break;

      case 4:
        print("=========================================");
        print("           MENU HAPUS ARMADA             ");
        print("=========================================");
        print("1. Wilayah A");
        print("2. Wilayah B");
        print("3. Wilayah C");
        print("4. Wilayah D");
        print("=========================================");
        stdout.write("Pilih Wilayah (A/B/C/D) = ");
        var wilayahhapus = stdin.readLineSync()!.toUpperCase();

        if(wilayahhapus == 'A' || wilayahhapus == 'B' || wilayahhapus == 'C' || wilayahhapus == 'D'){
          print("Opsi Berhasil Masuk");
        }else{
          print("Masukkan Ulang Opsi Wilayah!!");
        }

        switch(wilayahhapus){
          case 'A':
            if(daftarwilayahA.isEmpty){
              print("Armada di Wilayah A Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftarwilayahA.length; i++){
                stdout.write("${i + 1}. ");
                daftarwilayahA[i].cetakarmada();
              }
              stdout.write("Masukkan Kode Armada yang Ingin Dihapus = ");
              var kodehapus = stdin.readLineSync();

              bool ada = daftarwilayahA.any((element) => element.kodearmada == kodehapus);
              if(ada){
                daftarwilayahA.removeWhere((element) => element.kodearmada == kodehapus);
                print("Armada Berhasil Dihapus dari Wilayah A!");
              }else{
                print("Kode Armada Tidak Ditemukan!");
              }
            }
            break;

          case 'B':
            if(daftarwilayahB.isEmpty){
              print("Armada di Wilayah B Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftarwilayahB.length; i++){
                stdout.write("${i + 1}. ");
                daftarwilayahB[i].cetakarmada();
              }
              stdout.write("Masukkan Kode Armada yang Ingin Dihapus = ");
              var kodehapus = stdin.readLineSync();

              bool ada = daftarwilayahB.any((element) => element.kodearmada == kodehapus);
              if(ada){
                daftarwilayahB.removeWhere((element) => element.kodearmada == kodehapus);
                print("Armada Berhasil Dihapus dari Wilayah B!");
              }else{
                print("Kode Armada Tidak Ditemukan!");
              }
            }
            break;

          case 'C':
            if(daftarwilayahC.isEmpty){
              print("Armada di Wilayah C Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftarwilayahC.length; i++){
                stdout.write("${i + 1}. ");
                daftarwilayahC[i].cetakarmada();
              }
              stdout.write("Masukkan Kode Armada yang Ingin Dihapus = ");
              var kodehapus = stdin.readLineSync();

              bool ada = daftarwilayahC.any((element) => element.kodearmada == kodehapus);
              if(ada){
                daftarwilayahC.removeWhere((element) => element.kodearmada == kodehapus);
                print("Armada Berhasil Dihapus dari Wilayah C!");
              }else{
                print("Kode Armada Tidak Ditemukan!");
              }
            }
            break;

          case 'D':
            if(daftarwilayahD.isEmpty){
              print("Armada di Wilayah D Masih Kosong!!!");
            }else{
              for(int i = 0; i < daftarwilayahD.length; i++){
                stdout.write("${i + 1}. ");
                daftarwilayahD[i].cetakarmada();
              }
              stdout.write("Masukkan Kode Armada yang Ingin Dihapus = ");
              var kodehapus = stdin.readLineSync();

              bool ada = daftarwilayahD.any((element) => element.kodearmada == kodehapus);
              if(ada){
                daftarwilayahD.removeWhere((element) => element.kodearmada == kodehapus);
                print("Armada Berhasil Dihapus dari Wilayah D!");
              }else{
                print("Kode Armada Tidak Ditemukan!");
              }
            }
            break;
        }
        break;

      case 5:
        menukeluar_selesai();
        break;
    }
  }

  void menumasukpin(){
    print("=============================");
    print("        MASUK PIN ANDA       ");
    print("=============================");
    stdout.write("Masukkan PIN Anda (Angka) = ");
    var masukpinn = int.parse(stdin.readLineSync()!);

    if(masukpinn == pin){
      print("Selamat Anda Berhasil Memasukkan PIN yang Benar!!!");
      sistemjalan = true;
    }else{
      print("PIN Salah! Mohon untuk Mencoba Lagi");
    }
  }

  while(sistemjalan == false){
    menumasukpin();
  }

  while(sistemjalan == true){
    menuutama();
  }
}