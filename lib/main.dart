import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'dart:math';

// Variabel global untuk menampung hasil gizi
Map<String, double> nutritionResult = {
  "Protein": 0,
  "Karbohidrat": 0,
  "Lemak": 0,
  "Vitamin": 0,
};

void main() {
  runApp(NutriPredictApp());
}

class NutriPredictApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prediksi Gizi Makanan',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: MainNavigation(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainNavigation extends StatefulWidget {
  @override
  _MainNavigationState createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    NutritionPage(),
    AboutPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Hasil Gizi"),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: "Tentang"),
        ],
      ),
    );
  }
}

// ------------------- PAGE 1: HOME -------------------
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  File? _image;
  final picker = ImagePicker();

  Future<void> _getImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });

      // Simulasi proses prediksi (acak persentase)
      await Future.delayed(const Duration(seconds: 2));

      final random = Random();
      nutritionResult = {
        "Protein": 10 + random.nextInt(40).toDouble(),
        "Karbohidrat": 20 + random.nextInt(50).toDouble(),
        "Lemak": 10 + random.nextInt(30).toDouble(),
        "Vitamin": 5 + random.nextInt(20).toDouble(),
      };

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Foto berhasil diproses untuk prediksi gizi!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Prediksi Gizi Makanan"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _image == null
                  ? Image.asset('assets/gambar1.png', height: 200)
                  : Image.file(_image!, height: 200),
              const SizedBox(height: 20),
              const Text(
                "Pilih gambar makanan untuk melihat prediksi gizinya.",
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // Tombol kamera & galeri
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _getImage(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text("Kamera"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 15),
                  ElevatedButton.icon(
                    onPressed: () => _getImage(ImageSource.gallery),
                    icon: const Icon(Icons.upload),
                    label: const Text("Galeri"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------- PAGE 2: NUTRITION -------------------
class NutritionPage extends StatefulWidget {
  @override
  _NutritionPageState createState() => _NutritionPageState();
}

class _NutritionPageState extends State<NutritionPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hasil Prediksi Gizi"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              "Persentase Kandungan Gizi:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            ...nutritionResult.entries.map((entry) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("${entry.key} (${entry.value.toStringAsFixed(1)}%)"),
                  LinearProgressIndicator(
                    value: entry.value / 100,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(5),
                    backgroundColor: Colors.grey[300],
                    color: Colors.green,
                  ),
                  const SizedBox(height: 15),
                ],
              );
            }).toList(),

            if (nutritionResult["Protein"] == 0)
              const Text(
                "\nBelum ada data. Silakan upload foto di halaman Beranda.",
                style: TextStyle(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
          ],
        ),
      ),
    );
  }
}

// ------------------- PAGE 3: ABOUT -------------------
class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tentang Aplikasi"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text("Prediksi Gizi Makanan",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text(
              "Aplikasi ini membantu pengguna mengetahui estimasi kandungan gizi "
              "dari makanan berdasarkan foto yang diambil atau diunggah. "
              "Dikembangkan menggunakan Flutter dengan simulasi prediksi gizi.",
              textAlign: TextAlign.justify,
            ),
            SizedBox(height: 20),
            Text("Dibuat oleh: Mahasiswa Teknik Informatika",
                style: TextStyle(fontWeight: FontWeight.bold)),
            Text("Versi: 1.0.0"),
          ],
        ),
      ),
    );
  }
}
