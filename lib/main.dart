//import 'package:flutter/foundation.dart';
import 'package:kasirku_mini/models/models.dart';
// Hanya mengimpor 1 file saja karena di file models sudah mengekspor semua file

// P 1 (Pertemuan 1)
// void main() {
//   String namaProduk = 'Nasi Goreng';
//   String kategori = 'Makanan Berat';
//   double harga = 15000;
//   int stok = 20;
//   bool tersedia = stok > 0;
//   print('Nama: $namaProduk');
//   print('Kategori: $kategori');
//   print('Harga: Rp$harga');
//   print('Stok: $stok');
//   print('Tersedia: $tersedia');
// }

// P 2
// void main () {
//   final nasiGoreng = Produk.restok('MKN001', 'Nasi Goreng', 'Makanan Berat', 15000, 20);
//   final esTeh = Produk.baru('MNM001', 'Es Teh Manis', 'Minuman Dingin', 5000);
//   final esJeruk = Produk.habis('MNM002', 'Es Jeruk', 'Minuman Dingin', 8000);
//
//   print('${nasiGoreng.nama}: stok ${nasiGoreng.stok}, tersedia: ${nasiGoreng.tersedia}');
//   print('${esTeh.nama}: stok ${esTeh.stok}, tersedia: ${esTeh.tersedia}');
//   print('${esJeruk.nama}: stok ${esJeruk.stok}, tersedia: ${esJeruk.tersedia}');
// }

// P 3
// void main() {
//   final nasiGoreng = Produk.restok('MKN001', 'Nasi Goreng', 'Makanan Berat', 15000, 20);
//
//   print(nasiGoreng.tampilkanInfo('Menu: '));
//   nasiGoreng.tambahStok(5, 'kiriman pagi');
//   nasiGoreng.aturDiskon(persen: 10, alasan: 'promo akhir pekan');
//   print(nasiGoreng.cetakStruk());
// }

// P 4
// void main() {
//   final kategoriUnik = <String>{};
//   kategoriUnik.add('Makanan Berat');
//   kategoriUnik.add('Minuman Dingin');
//   kategoriUnik.add('Makanan Berat'); // duplikat, akan diabaikan
//   if (kDebugMode) {
//     debugPrint('$kategoriUnik');
//   } // hanya 2 elemen
// }

// P 5

// final p = Produk('X', 'Test', 'Test', 1000, 1); // akan MERAH — error!
// nasiGoreng.harga = 15000;
// nasiGoreng.harga = -100;
// void main() {
//   final nasiGoreng = ProdukBiasa.restok( 'MKN001', 'Nasi Goreng', 'Makanan Berat', 15000, 20);
//
//   print(nasiGoreng.nama);
//   print(nasiGoreng.harga);
// }

// P 6
// void main() {
//   final nasiGoreng = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 20);
//   final esTeh = ProdukMinuman.restok('MNM001', 'Es Teh Manis', 5000, 30, dingin: true);
//   final keranjang = Keranjang()
//   ..tambah(nasiGoreng, jumlah: 2)
//   ..tambah(esTeh)
//   ..tambah(esTeh);
//   final transaksi = Kasir('Kasir 1').layani(keranjang);
//
//   print(esTeh.tampilkanInfo('Menu: '));
//   final teh = ProdukMinuman.restok('MNM003', 'Teh Hangat', 4000, 10);
//   print(teh.tampilkanInfo('Menu: '));
//
//   print(transaksi.items.length);
//   print(transaksi.totalHarga);
//   print(nasiGoreng.kategori);
//   print(esTeh.kategori);
// }

// P 7
// superclass hanya boleh 1
// abstract class produkY extends Produk{}
// class produkX extends Produk {
// void main() {
// final nasiGoreng = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 10);
// final esTeh = ProdukMinuman.restok('MNM001', 'Es Teh Manis', 5000, 20, dingin: true);
//
// final trx = Transaksi('TRX-001')
//   ..tambahItem(nasiGoreng, 2)
//   ..tambahItem(esTeh, 2);
//
// print(trx.cetakStruk);
//   final List<Produk> katalog = [
//     ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 10),
//     ProdukMinuman.restok('MNM001', 'Es Teh Manis', 5000, 20),
//     ProdukPromo('MKN002', 'Ayam Goreng', 'Makanan', 20000, 10, persenPromo: 10)
//   ];
// //   Loop yang SAMA, method yang SAMA namanya, tapi hasil BEDA per jenis produk.
//   for (final produk in katalog) {
//     if (kDebugMode) {
//       debugPrint('${produk.nama}: pajak Rp${produk.hitungPajak()}');
//     }
//   }
// }

// P10
void main() {
  final produk = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 2);
  final keranjang = Keranjang()..tambah(produk, jumlah: 5); // sengaja melebihi stok

  try {
    final transaksi = keranjang.checkout();
    print('Checkout berhasil: ${transaksi.idTransaksi}');
  } on StokTidakCukupException catch (e) {
    print('Gagal: ${e.pesan}');
  } on KeranjangKosongException catch (e) {
    print('Gagal: ${e.pesan}');
  } finally {
    print('Proses checkout selesai diproses.'); // selalu jalan, berhasil atau gagal
  }

  print(produk.catatan ??'Belum ada catatan');
}