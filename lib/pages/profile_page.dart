import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(      //Menampilkan judul halaman “Profil Saya”
        elevation: 0,
        backgroundColor: Colors.blue,
        title: const Text('Profil Saya',
            style: TextStyle(color: Colors.white)),
        leading: IconButton(  //icon back
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ================= HEADER profil =================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30),
              color: Colors.blue,
              child: Column(
                children: const [
                  CircleAvatar(
                    radius: 55,
                    backgroundImage: AssetImage('assets/images/monaaa.jpeg'),
                  ),
                  SizedBox(height: 15),
                  _ProfileRow(icon: Icons.person, text: 'Monica Febri Dwi Cahyani', bold: true),              
                  _ProfileRow(icon: Icons.email, text: 'monicafebridwimonica@gmail.com'),
                  _ProfileRow(icon: Icons.badge, text: 'NPM 2307051010'),
                  _ProfileRow(icon: Icons.phone, text: '+62 812 3456 7890'),
                ],
              ),
            ),

            // ================= INFO CARD =================
            _InfoCard(),

            // ================= MENU LIST =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  ...[
                    {'icon': Icons.person_outline, 'title': 'Edit Profil'},
                    {'icon': Icons.notifications_none, 'title': 'Notifikasi'},
                    {'icon': Icons.lock_outline, 'title': 'Keamanan Akun'},
                    {'icon': Icons.help_outline, 'title': 'Pusat Bantuan'},
                    {'icon': Icons.info_outline, 'title': 'Tentang Aplikasi'},
                  ].map((item) => _buildMenuTile(
                        icon: item['icon'] as IconData,
                        title: item['title'] as String,
                        onTap: () {},
                      )),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    onPressed: () =>
                        Navigator.pushReplacementNamed(context, '/login'),
                    icon: const Icon(Icons.logout),
                    label: const Text('Logout'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 80, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                  ),
                  const SizedBox(height: 25),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== MENU TILE (list item) =====
  static Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 1,
      child: ListTile(
        leading: CircleAvatar(
          radius: 20,
          backgroundColor: Colors.blue.withOpacity(0.1),
          child: Icon(icon, color: Colors.blue),
        ),
        title: Text(title,
            style:
                const TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}

// ===== ROW UNTUK mnampilkan PROFIL (nama, NPM, email, hp) =====
class _ProfileRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool bold;

  const _ProfileRow({
    required this.icon,
    required this.text,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white70, size: 18),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              color: Colors.white70,
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
              fontSize: bold ? 18 : 14,
            ),
          ),
        ],
      ),
    );
  }
}

// ===== KARTU INFO (pesanan, poin, saldo) =====
class _InfoCard extends StatelessWidget {
  // ignore: unused_element_parameter
  const _InfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          _InfoItem(icon: Icons.shopping_bag, title: 'Pesanan', value: '12'),
          _InfoItem(icon: Icons.star, title: 'Poin', value: '320'),
          _InfoItem(
              icon: Icons.account_balance_wallet,
              title: 'Saldo',
              value: 'Rp 150.000'),
        ],
      ),
    );
  }
}

// ===== ITEM INFO KECIL untuk menampilkan pesanan, poin, saldo=====
class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoItem({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue, size: 30),
        const SizedBox(height: 8),
        Text(value,
            style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.black)),
        const SizedBox(height: 4),
        Text(title,
            style: const TextStyle(fontSize: 13, color: Colors.black54)),
      ],
    );
  }
}
