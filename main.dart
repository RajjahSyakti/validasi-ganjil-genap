import 'dart:io';

void main() {
  print("selamat datang di program validasi ganjil genap! ");

  while (true) {
    print("1. validasikan");
    print("2. history");
    print("3. keluar");

    stdout.write("pilih!: ");
    String option = stdin.readLineSync()!;

    switch (option) {
      case "1":
        play();
        break;
      case "2":
        tampilkanHistory();
        break;
      case "3":
        print("terima kasih sudah mampir");
        exit(0);
    }
  }
}

List history = [];
int jumlahGenap = 0;
int jumlahGanjil = 0;

void play() {
  stdout.write("masukan angka kamu! =");
  int angkaUser = int.parse(stdin.readLineSync()!);

  if (angkaUser % 2 == 0) {
    print(" $angkaUser = genap");
    history.add("$angkaUser = genap");
    jumlahGenap++;
  } else {
    print(" $angkaUser = ganjil");
    history.add("$angkaUser = ganjil");
    jumlahGanjil++;
  }
}

void tampilkanHistory() {
  print("history perhitungan");
  for (var item in history) {
    print(item);
  }
  print("jumlah angka ganjilnya adalah: $jumlahGanjil");
  print("jumlah angka genapnya adalah: $jumlahGenap");
}
