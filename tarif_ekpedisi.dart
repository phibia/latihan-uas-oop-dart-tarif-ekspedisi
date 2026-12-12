mixin TarifEkspedisi {
  double hitungtotaltarif(double tarif, int hari, int unit) {
    double total = tarif * hari * unit;

    if (unit > 2) {
      total = total + ((unit - 2) * 100000 * hari);
    }

    if (hari > 5) {
      total = total * 0.9;
    }

    return total;
  }
}