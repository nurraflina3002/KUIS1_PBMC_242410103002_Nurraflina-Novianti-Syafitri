import 'dart:io';

void main() {
  int jumlahBarang;
  double harga, total = 0;

  print("=== PROGRAM KASIR SEDERHANA ===");

  // Input jumlah barang
  stdout.write("Masukkan jumlah barang: ");
  jumlahBarang = int.parse(stdin.readLineSync()!);

  // Perulangan untuk input harga barang
  for (int i = 1; i <= jumlahBarang; i++) {
    stdout.write("Masukkan harga barang ke-$i: ");
    harga = double.parse(stdin.readLineSync()!);
    total += harga;
  }

  print("\nTotal harga sebelum diskon: Rp$total");

  // Percabangan untuk diskon
  if (total > 100000) {
    double diskon = total * 0.1;
    total -= diskon;
    print("Anda mendapatkan diskon 10% sebesar Rp$diskon");
  } else {
    print("Tidak mendapatkan diskon");
  }

  print("Total yang harus dibayar: Rp$total");
}




