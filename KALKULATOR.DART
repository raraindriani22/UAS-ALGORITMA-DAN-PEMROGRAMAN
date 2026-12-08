import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// WARNA TEMA
const Color biru = Color(0xFF3B82F6);
const Color biruTua = Color(0xFF1E3A8A);
const Color biruMuda = Color(0xFFDBEAFE);
const Color pink = Color(0xFFEC4899);
const Color pinkMuda = Color(0xFFFCE7F3);

const LinearGradient gradasiUtama = LinearGradient(
  colors: [biru, pink],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const LinearGradient gradasiLatar = LinearGradient(
  colors: [biruMuda, pinkMuda],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: pink)),
      home: const HalamanDepan(),
    );
  }
}

// HALAMAN DEPAN

class HalamanDepan extends StatelessWidget {
  const HalamanDepan({super.key});

  Widget barisData(IconData ikon, String label, String isi) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: pinkMuda,
            child: Icon(ikon, color: pink),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: Colors.grey)),
                Text(
                  isi,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: biruTua,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: gradasiUtama),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(25),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.calculate_rounded, size: 70, color: pink),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'KALKULATOR SEDERHANA',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 15,
                          offset: Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        barisData(Icons.person, 'Nama', 'Rara Indriani'),
                        barisData(Icons.badge, 'NIM', 'D0426004'),
                        barisData(Icons.school, 'Prodi', 'Sistem Informasi'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 35),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: pink,
                        shape: const StadiumBorder(),
                        elevation: 6,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HalamanKalkulator(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.play_arrow_rounded, size: 30),
                      label: const Text(
                        'Mulai',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// HALAMAN KALKULATOR

class HalamanKalkulator extends StatefulWidget {
  const HalamanKalkulator({super.key});

  @override
  State<HalamanKalkulator> createState() => _HalamanKalkulatorState();
}

class _HalamanKalkulatorState extends State<HalamanKalkulator> {
  String tampilan = '0';
  String riwayat = '';
  double angkaPertama = 0;
  String operator = '';
  bool angkaBaru = false;

  void reset() {
    tampilan = '0';
    riwayat = '';
    angkaPertama = 0;
    operator = '';
    angkaBaru = false;
  }

  // Merapikan hasil, misalnya 5.0 menjadi 5
  String format(double nilai) {
    if (!nilai.isFinite) return 'Error';
    double rapi = double.parse(nilai.toStringAsPrecision(12));
    if (rapi.abs() < 1e15 && rapi == rapi.truncateToDouble()) {
      return rapi.toStringAsFixed(0);
    }
    return rapi.toString();
  }

  void hitung() {
    double angkaKedua = double.parse(tampilan);
    double hasil = 0;

    switch (operator) {
      case '+':
        hasil = angkaPertama + angkaKedua;
        break;
      case '-':
        hasil = angkaPertama - angkaKedua;
        break;
      case '×':
        hasil = angkaPertama * angkaKedua;
        break;
      case '÷':
        // Pembagian dengan nol menghasilkan Error
        hasil = angkaKedua == 0 ? double.nan : angkaPertama / angkaKedua;
        break;
    }

    riwayat = '${format(angkaPertama)} $operator ${format(angkaKedua)} =';
    tampilan = format(hasil);
    operator = '';
    angkaBaru = true;
  }

  void tombolDitekan(String tombol) {
    setState(() {
      if (tombol == 'C' || tampilan == 'Error') {
        reset();
        if (!'0123456789'.contains(tombol)) return;
      }

      if (tombol == 'C') return;

      if (tombol == '⌫') {
        if (angkaBaru) return;
        tampilan = tampilan.substring(0, tampilan.length - 1);
        if (tampilan.isEmpty || tampilan == '-') tampilan = '0';
      } else if (tombol == '%') {
        tampilan = format(double.parse(tampilan) / 100);
        angkaBaru = false;
      } else if (tombol == '±') {
        if (tampilan != '0') {
          tampilan = tampilan.startsWith('-')
              ? tampilan.substring(1)
              : '-$tampilan';
        }
      } else if (['+', '-', '×', '÷'].contains(tombol)) {
        // Hitung dulu jika ada operasi berantai, misalnya 2 + 3 + 4
        if (operator.isNotEmpty && !angkaBaru) hitung();
        if (tampilan == 'Error') return;
        angkaPertama = double.parse(tampilan);
        operator = tombol;
        riwayat = '${format(angkaPertama)} $operator';
        angkaBaru = true;
      } else if (tombol == '=') {
        if (operator.isNotEmpty) hitung();
      } else if (tombol == '.') {
        if (angkaBaru) {
          tampilan = '0.';
          angkaBaru = false;
        } else if (!tampilan.contains('.')) {
          tampilan += '.';
        }
      } else {
        if (angkaBaru || tampilan == '0') {
          if (operator.isEmpty) riwayat = '';
          tampilan = tombol;
          angkaBaru = false;
        } else if (tampilan.length < 15) {
          tampilan += tombol;
        }
      }
    });
  }

  Widget tombol(String teks, Color warna, Color warnaTeks) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: warna,
            foregroundColor: warnaTeks,
            padding: EdgeInsets.zero,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
          ),
          onPressed: () => tombolDitekan(teks),
          child: Text(
            teks,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  Widget angka(String teks) => tombol(teks, Colors.white, biruTua);
  Widget operasi(String teks) => tombol(teks, pink, Colors.white);
  Widget fungsi(String teks) => tombol(teks, biru, Colors.white);

  Widget baris(List<Widget> isi) {
    return Expanded(
      child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: isi),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Kalkulator',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        foregroundColor: Colors.white,
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: gradasiUtama),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: gradasiLatar),
        child: SafeArea(
          child: Column(
            children: [
              // LAYAR HASIL
              Expanded(
                flex: 2,
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(15),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: gradasiUtama,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 12,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        riwayat,
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.white70,
                        ),
                      ),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          tampilan,
                          style: const TextStyle(
                            fontSize: 56,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // TOMBOL
              Expanded(
                flex: 5,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(9, 0, 9, 12),
                  child: Column(
                    children: [
                      baris([
                        fungsi('C'),
                        fungsi('⌫'),
                        fungsi('%'),
                        operasi('÷'),
                      ]),
                      baris([angka('7'), angka('8'), angka('9'), operasi('×')]),
                      baris([angka('4'), angka('5'), angka('6'), operasi('-')]),
                      baris([angka('1'), angka('2'), angka('3'), operasi('+')]),
                      baris([angka('±'), angka('0'), angka('.'), operasi('=')]),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
