import 'dart:io';

// Enum untuk status mahasiswa
enum StatusMahasiswa { aktif, nonaktif }

class Mahasiswa {
  String nama;
  int umur;
  StatusMahasiswa status;

  Mahasiswa(this.nama, this.umur, this.status);

  // Fungsi perkenalan
  void perkenalan() {
    print("\nHalo, nama saya $nama dan saya berumur $umur tahun.");
  }

  // Mengecek apakah sudah dewasa
  bool cekDewasa() {
    return umur >= 18;
  }

  // Menampilkan status mahasiswa
  void tampilkanStatus() {
    print("Status mahasiswa: ${status == StatusMahasiswa.aktif ? "Aktif" : "Nonaktif"}");
  }
}

void main() {
  try {
    // Input nama
    stdout.write("Masukkan nama mahasiswa: ");
    String? nama = stdin.readLineSync();

    if (nama == null || nama.isEmpty) {
      throw Exception("Nama tidak boleh kosong!");
    }

    // Input umur
    stdout.write("Masukkan umur mahasiswa: ");
    String? inputUmur = stdin.readLineSync();
    int umur = int.parse(inputUmur ?? "0");

    if (umur <= 0) {
      throw Exception("Umur tidak valid!");
    }

    // Input status
    stdout.write("Apakah mahasiswa aktif? (ya/tidak): ");
    String? inputStatus = stdin.readLineSync();
    StatusMahasiswa status;

    if (inputStatus != null && inputStatus.toLowerCase() == "ya") {
      status = StatusMahasiswa.aktif;
    } else {
      status = StatusMahasiswa.nonaktif;
    }

    // Membuat objek mahasiswa
    Mahasiswa mhs = Mahasiswa(nama, umur, status);

    // Menampilkan hasil
    mhs.perkenalan();
    print(mhs.cekDewasa()
        ? "Mahasiswa ini sudah dewasa."
        : "Mahasiswa ini belum dewasa.");
    mhs.tampilkanStatus();

  } catch (e) {
    print("Terjadi kesalahan: $e");
  }
}
