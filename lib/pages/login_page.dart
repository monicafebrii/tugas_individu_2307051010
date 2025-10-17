import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}
// kerangka login
class _LoginPageState extends State<LoginPage> {
  final phoneController = TextEditingController();
  final pinController = TextEditingController();

  InputDecoration _inputDecoration(String label, IconData icon) { // membuat gaya input field yang sama
    return InputDecoration(
      filled: true,
      fillColor: Colors.white.withOpacity(0.15),
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      prefixIcon: Icon(icon, color: Colors.white70),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: Colors.white70),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: Colors.white54),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: Colors.white, width: 1.2),
      ),
    );
  }

//desain tampilan utama
  @override
  Widget build(BuildContext context) {
    return Scaffold(                   // kerangka utama
      body: Container(                 //  bg gradasi warna
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1976D2), Color(0xFF512DA8)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(                       //  konten posisi tengah
          child: SingleChildScrollView(      // bisa di scroll
            padding: const EdgeInsets.all(24), // jarak keliling agar tidak ke pinngir layar
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // monaa/logo/ foto profile
                const CircleAvatar(
                  radius: 55,
                  backgroundImage: AssetImage('assets/images/monamartlogo.jpeg'),
                ),
                const SizedBox(height: 25),

                // 🧊 Card/ kotak login transparan
                Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: Colors.white30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const Text(   // menampilkan sambutan
                        "Selamat Datang di Mona Mart!",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      const Text("Masuk untuk melanjutkan ke aplikasi",
                          style: TextStyle(color: Colors.white70)),
                      const SizedBox(height: 25),

                      // 📱 Input fields / kolom input user
                      TextField(
                        controller: phoneController, // yang  mengimpan teks yg telah diketik
                        keyboardType: TextInputType.phone,
                        style: const TextStyle(color: Colors.white),
                        decoration: _inputDecoration('No. Handphone', Icons.phone),
                      ),
                      const SizedBox(height: 16),
                      TextField(
                        controller: pinController,
                        obscureText: true, // teks disembunyikan karena pin
                        style: const TextStyle(color: Colors.white),
                        decoration: _inputDecoration('PIN Mona Martku', Icons.lock_outline),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          child: const Text("Lupa PIN?", style: TextStyle(color: Colors.white70)),
                        ),
                      ),

                      //  Tombol Masuk
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.blueAccent,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15)),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: () {
                            Navigator.pushReplacementNamed(context, '/dashboard'); // halaman login akan diganti
                          },
                          child: const Text("Masuk",
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      // ajakan menuju halaman pendaftaran, tp belum konek
                      const SizedBox(height: 20),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Belum punya akun? ",
                              style: TextStyle(color: Colors.white70)),
                          Text("Daftar disini",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
