import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator Mahasiswa',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HalamanDepan(),
    );
  }
}

// HALAMAN DEPAN
class HalamanDepan extends StatelessWidget {
  const HalamanDepan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.school, size: 90, color: Colors.blue),

              const SizedBox(height: 20),

              const Text(
                'KALKULATOR MAHASISWA',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),

              const SizedBox(height: 30),

              Card(
                elevation: 5,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: const [
                      Text(
                        'IDENTITAS MAHASISWA',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 20),

                      Text('Nama: NURUL SAKIRA TAMRIN'),
                      SizedBox(height: 12),

                      Text('NIM: D0426504'),
                      SizedBox(height: 12),

                      Text('Prodi: Sistem Informasi'),
                      SizedBox(height: 12),

                      Text('Fakultas: Teknik'),
                      SizedBox(height: 12),

                      Text('Universitas Sulawesi Barat'),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HalamanKalkulator(),
                      ),
                    );
                  },
                  child: const Text(
                    'MASUK KALKULATOR',
                    style: TextStyle(fontSize: 18),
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

// HALAMAN KALKULATOR
class HalamanKalkulator extends StatefulWidget {
  const HalamanKalkulator({super.key});

  @override
  State<HalamanKalkulator> createState() => _HalamanKalkulatorState();
}

class _HalamanKalkulatorState extends State<HalamanKalkulator> {
  String angka = '0';
  double angkaPertama = 0;
  String operasi = '';
  bool inputBaru = true;

  void hitung(String tombol) {
    setState(() {
      if (tombol == 'C') {
        angka = '0';
        angkaPertama = 0;
        operasi = '';
        inputBaru = true;
      } else if (['+', '-', '×', '÷'].contains(tombol)) {
        angkaPertama = double.tryParse(angka) ?? 0;
        operasi = tombol;
        inputBaru = true;
      } else if (tombol == '=') {
        double angkaKedua = double.tryParse(angka) ?? 0;
        double hasil = 0;

        switch (operasi) {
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
            if (angkaKedua == 0) {
              angka = 'Tidak bisa dibagi 0';
              operasi = '';
              inputBaru = true;
              return;
            }
            hasil = angkaPertama / angkaKedua;
            break;
        }

        angka = hasil.toString();

        if (angka.endsWith('.0')) {
          angka = angka.substring(0, angka.length - 2);
        }

        operasi = '';
        inputBaru = true;
      } else {
        if (inputBaru) {
          angka = tombol;
          inputBaru = false;
        } else {
          angka += tombol;
        }
      }
    });
  }

  Widget tombol(String teks) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: ElevatedButton(
          onPressed: () => hitung(teks),
          style: ElevatedButton.styleFrom(
            backgroundColor: ['+', '-', '×', '÷', '='].contains(teks)
                ? Colors.orange
                : Colors.blueGrey,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(20),
          ),
          child: Text(teks, style: const TextStyle(fontSize: 25)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kalkulator'), centerTitle: true),

      body: Column(
        children: [
          const SizedBox(height: 25),

          const Text(
            'KALKULATOR SEDERHANA',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            alignment: Alignment.centerRight,
            child: Text(
              angka,
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
          ),

          const Spacer(),

          Row(children: [tombol('7'), tombol('8'), tombol('9'), tombol('÷')]),

          Row(children: [tombol('4'), tombol('5'), tombol('6'), tombol('×')]),

          Row(children: [tombol('1'), tombol('2'), tombol('3'), tombol('-')]),

          Row(children: [tombol('C'), tombol('0'), tombol('='), tombol('+')]),

          const SizedBox(height: 25),
        ],
      ),
    );
  }
}
