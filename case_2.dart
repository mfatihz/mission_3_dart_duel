void main() {
  BankAccount nasabah = new BankAccount(
    namaPemilik: 'Fatih',
    saldo: 1234567
  );

  // setor valid
  nasabah.setor = 1000;

  // setor tidak valid
  nasabah.setor = -1000;
  
  // tarik valid
  nasabah.tarik = 1000000;
  
  // tarik tidak valid
  nasabah.tarik = -1000000;
  nasabah.tarik = 1000000;

  nasabah.printSaldo();
}

class BankAccount {
  final String _namaPemilik;
  double _saldo;

  BankAccount({
    required String namaPemilik,
    double saldo = 0,
  }): _namaPemilik = namaPemilik,
        _saldo = saldo {
    print("💰 Halo $_namaPemilik!\nSaldo awal: Rp. $_saldo");
  }

  // getter
  String get namaPemilik => _namaPemilik;
  double get saldo => _saldo;

  // setter
  void set setor(double jumlah) {
    if (jumlah <= 0) {
      print("⚠️ Gagal! Jumlah setoran harus lebih besar dari Rp. 0");
      return;
    }
    
    _saldo += jumlah;
    print("Setor tunai: Rp. ${jumlah} -> Sukses!\nSaldo sekarang: Rp. ${saldo}");
  }

  void set tarik(double jumlah) {
    if (jumlah <= 0) {
      print("⚠️ Gagal! Jumlah penarikan harus lebih besar dari Rp. 0");
      return;
    }

    if (jumlah > saldo) {
      print("⚠️ Gagal! Saldo tidak cukup. Kurang: Rp. ${jumlah - saldo}");
      return;
    }
    
    _saldo -= jumlah;
    print("Sukses! Saldo tersisa: Rp. ${saldo}");
  }

  void printSaldo(){
    print("${"=" * 50}\nNasabah\t: $_namaPemilik\nSaldo\t: Rp. $_saldo\n${"=" * 50}");
  }
}