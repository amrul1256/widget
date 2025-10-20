import 'package:flutter/material.dart';

class ProfilMahasiswaWidget extends StatelessWidget {
  const ProfilMahasiswaWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF), // background cerah
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Nama mahasiswa",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  letterSpacing: 0.5,
                ),
              ),

              const SizedBox(height: 40),

              // Avatar dengan foto diri
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 55,
                  backgroundColor: Colors.white,
                  backgroundImage: const AssetImage(
                    'assets/images/lib/OIP.jpeg',
                  ), // ganti dengan foto kamu
                  // kalau mau pakai URL:
                  // backgroundImage: NetworkImage('https://example.com/foto.jpg'),
                ),
              ),

              const SizedBox(height: 25),

              // Nama mahasiswa
              const Text(
                "Muhammad amrul Sihabbuddin",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 6),

              // Jurusan
              const Text(
                "Mahasiswa Informatika",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 30),

              // Tombol lihat detail
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurpleAccent.shade100,
                  foregroundColor: Colors.deepPurple.shade900,
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 14,
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Menampilkan detail mahasiswa..."),
                    ),
                  );
                },
                icon: const Icon(Icons.info_outline_rounded),
                label: const Text(
                  "Lihat Detail",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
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
