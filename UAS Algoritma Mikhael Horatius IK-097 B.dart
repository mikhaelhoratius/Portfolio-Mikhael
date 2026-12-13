import 'dart:io';

void main() {
  //Variabel - Variabel yang digunakan
  String jenisKursus = "";
  String materiKursus = "";
  String kelas = "";
  String lamaKursus = "";
  String banyakPertemuan = "";
  String hari = "";
  String jam = "";
  String ulangi = "";

  double biayaKursus = 0;
  double diskon = 0;

  do {
    //Pertanyaan
    while (jenisKursus.toUpperCase().isEmpty) {
      stdout.write("Masukkan Jenis Kursus     : ");
      jenisKursus = stdin.readLineSync()!;
    }

    while (materiKursus.toUpperCase().isEmpty) {
      stdout.write("Masukkan Materi Kursus    : ");
      materiKursus = stdin.readLineSync()!;
    }

//Mencari Nilai Variabel Kelas, Lama Kursus, Banyak Pertemuan
    if (materiKursus.toUpperCase() == "AKUNTANSI") {
      kelas = "Reguler";
      lamaKursus = "2,5 Bulan";
      banyakPertemuan = "25 x 2 jam";
    } else if (materiKursus.toUpperCase() == "AUDIT") {
      kelas = "Intensive";
      lamaKursus = "2,5 Bulan";
      banyakPertemuan = "25 x 3 jam";
    } else if (materiKursus.toUpperCase() == "DESIGN GRAFIS") {
      kelas = "Reguler";
      lamaKursus = "2 Bulan";
      banyakPertemuan = "20 x 2 jam";
    } else if (materiKursus.toUpperCase() == "ENGLISH CONVERS") {
      kelas = "Private";
      lamaKursus = "1,5 Bulan";
      banyakPertemuan = "15 x 2 jam";
    } else if (materiKursus.toUpperCase() == "GENERAL ENGLISH") {
      kelas = "Private";
      lamaKursus = "2 Bulan";
      banyakPertemuan = "20 x 2 jam";
    } else if (materiKursus.toUpperCase() == "INTERMEDIATE") {
      kelas = "Intensive";
      lamaKursus = "3 Bulan";
      banyakPertemuan = "30 x 3 jam";
    } else if (materiKursus.toUpperCase() == "KEUANGAN") {
      kelas = "Intensive";
      lamaKursus = "3 Bulan";
      banyakPertemuan = "30 x 3 jam";
    } else if (materiKursus.toUpperCase() == "NET WORKING") {
      kelas = "Reguler";
      lamaKursus = "1 Bulan";
      banyakPertemuan = "10 x 2 jam";
    } else if (materiKursus.toUpperCase() == "OFFICE") {
      kelas = "Reguler";
      lamaKursus = "3 Bulan";
      banyakPertemuan = "30 x 2 jam";
    } else if (materiKursus.toUpperCase() == "PEMASARAN") {
      kelas = "Intensive";
      lamaKursus = "2,5 Bulan";
      banyakPertemuan = "25 x 3 jam";
    } else {
      kelas = "-";
      lamaKursus = "-";
      banyakPertemuan = "-";
    }

//Mencari Nilai Variabel Hari, Jam, Biaya, Diskon
    if (jenisKursus.toUpperCase() == "ACCOUNTING") {
      hari = "Selasa & Rabu";
      jam = "19.00 - 22.00";
      biayaKursus = 300000;
      diskon = biayaKursus * 0.2;
    } else if (jenisKursus.toUpperCase() == "BAHASA INGGRIS") {
      hari = "Sabtu & Minggu";
      jam = "09.00 - 11.00";
      biayaKursus = 225000;
      diskon = biayaKursus * 0.15;
    } else if (jenisKursus.toUpperCase() == "KOMPUTER") {
      hari = "Senin & Kamis";
      jam = "15.00 - 17.00";
      biayaKursus = 250000;
      diskon = biayaKursus * 0.1;
    } else if (jenisKursus.toUpperCase() == "MANAJEMEN") {
      hari = "Rabu & Jumat";
      jam = "19.00 - 22.00";
      biayaKursus = 275000;
      diskon = biayaKursus * 0.25;
    } else {
      hari = "-";
      jam = "-";
      biayaKursus = 0;
      diskon = 0;
    }

// Jika salah satu input tidak valid, reset semua output
    if (kelas == "-" || hari == "-") {
      kelas = "-";
      lamaKursus = "-";
      banyakPertemuan = "-";
      hari = "-";
      jam = "-";
      biayaKursus = 0;
      diskon = 0;
    }

//Menampilkan Hasil
    print("= = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =");
    print(" ");
    print("                    JIDANI COURSE CENTER");
    print(" ");
    print("= = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =");
    print(" ");
    print("Jenis Kursus             : $jenisKursus");
    print("Materi Kursus            : $materiKursus");
    print("Kelas Kursus             : $kelas");
    print("Lamanya Kursus           : $lamaKursus");
    print("Banyak Pertemuan Kursus  : $banyakPertemuan");
    print("Hari Pertemuan Kursus    : $hari");
    print("Jam Pertemuan Kursus     : $jam");
    print("Biaya Kursus             : $biayaKursus");
    print("Diskon Kursus            : $diskon");
    print(" ");
    print("= = = = = = = = = = = = = = = = = = = = = = = = = = = = = = = =");
    print(" ");

//Muncul Pertanyaan Lagi
    stdout.write("Input Data Baru? [Ketik Y, ketik T] ");
    ulangi = stdin.readLineSync()!;

    jenisKursus = "";
    materiKursus = "";
  } while (ulangi.toUpperCase() == "Y");

  print("Terima Kasih telah Mengikuti Kursus kami :)");
}
