class Resources {
  int Quasar;
  int Chronon;

  Resources({
    required this.Quasar,
    required this.Chronon,
  });

  // Метод для обновления хрононов
  void addChronon() {
    if (Chronon < 4) {
      Chronon += 1;
    }
  }

  // Метод для траты ресурсов
  bool spendQuasar(int amount) {
    if (Quasar >= amount) {
      Quasar -= amount;
      return true;
    }
    return false;
  }
}
