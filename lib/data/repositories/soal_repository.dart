import 'package:flutter/material.dart';
import '../../domain/models/soal.dart';

class KategoriInfo {
  final String nama;
  final IconData ikon;
  final Color warna;
  const KategoriInfo(this.nama, this.ikon, this.warna);
}

class SoalRepository {
  const SoalRepository();

  static const kategori = [
    KategoriInfo('Fakultas', Icons.school, Colors.indigo),
    KategoriInfo('Fasilitas', Icons.apartment, Colors.teal),
    KategoriInfo('Sejarah', Icons.history_edu, Colors.deepOrange),
  ];

  static const _semua = [
    Soal(id: 1, kategori: 'Fakultas', pertanyaan: 'Universitas Nusa Putra berlokasi di kota/kabupaten apa?',
        pilihan: ['Bandung', 'Sukabumi', 'Bogor', 'Cianjur'], jawabanBenar: 1),
    Soal(id: 2, kategori: 'Fakultas', pertanyaan: 'Program studi Teknik Informatika berada di bawah fakultas apa?',
        pilihan: ['Fakultas Teknik, Komputer, dan Desain', 'Fakultas Kedokteran', 'Fakultas Hukum', 'Fakultas Pertanian'], jawabanBenar: 0),
    Soal(id: 3, kategori: 'Fakultas', pertanyaan: 'Manakah yang merupakan program studi di Nusa Putra?',
        pilihan: ['Astronomi', 'Sistem Informasi', 'Kedokteran Gigi', 'Oseanografi'], jawabanBenar: 1),
    Soal(id: 4, kategori: 'Fasilitas', pertanyaan: 'Fasilitas apa yang digunakan mahasiswa untuk praktikum komputer?',
        pilihan: ['Laboratorium Komputer', 'Dapur Umum', 'Hanggar', 'Studio Musik'], jawabanBenar: 0),
    Soal(id: 5, kategori: 'Fasilitas', pertanyaan: 'Tempat mahasiswa meminjam buku referensi kampus adalah...',
        pilihan: ['Kantin', 'Perpustakaan', 'Parkiran', 'Aula'], jawabanBenar: 1),
    Soal(id: 6, kategori: 'Fasilitas', pertanyaan: 'Wi-Fi kampus terutama dipakai untuk...',
        pilihan: ['Mencuci pakaian', 'Mengakses internet belajar', 'Memasak', 'Menyiram taman'], jawabanBenar: 1),
    Soal(id: 7, kategori: 'Sejarah', pertanyaan: 'Nusa Putra sebelumnya dikenal dengan nama...',
        pilihan: ['STT Nusa Putra', 'IKIP Sukabumi', 'Akademi Nusantara', 'Politeknik Putra'], jawabanBenar: 0),
    Soal(id: 8, kategori: 'Sejarah', pertanyaan: 'Nusa Putra berstatus sebagai perguruan tinggi...',
        pilihan: ['Negeri', 'Swasta', 'Militer', 'Internasional'], jawabanBenar: 1),
    Soal(id: 9, kategori: 'Sejarah', pertanyaan: 'Nusa Putra berada di provinsi...',
        pilihan: ['Jawa Tengah', 'Banten', 'Jawa Barat', 'DKI Jakarta'], jawabanBenar: 2),
  ];

  List<Soal> soalUntuk(String kategori) =>
      _semua.where((s) => s.kategori == kategori).toList();
}
