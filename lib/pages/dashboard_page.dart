import 'package:flutter/material.dart';
import 'profile_page.dart';

class DashboardPage extends StatefulWidget { //tampilan bisa berubah
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0; // mengatur tab mana yang sedang aktif
  final PageController _bannerController = PageController();

  void _onItemTapped(int index) {     // Fungsi ini dijalankan ketika user menekan tombol buttomnav
    if (index == 1) {                 // diarahkan ke halaman ProfilePage.
      Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfilePage()));
    }
    setState(() => _selectedIndex = index);
  }
// kerangka halaman 
  @override
  Widget build(BuildContext context) {
    return Scaffold(                       // membuat halaman terstruktur dan rapi.
      resizeToAvoidBottomInset: false,     // supaya tampilan tidak geser saat kybord muncul 
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(           // app atas
        elevation: 0,
        titleSpacing: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2196F3), Color(0xFF64B5F6)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: _searchBar(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: 'Logout',
            onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
          ),
          const SizedBox(width: 10),
        ],
      ),

      body: SafeArea(        // pastikan tampilan tidak tertutup area notif
        child: SingleChildScrollView(         // bisa di scroll
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 20),
          // padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionTitle('Saldo & Poin Anda'),
              _saldoSection(),
              _sectionTitle('Promo Spesial'),
              _promoSection(),
              _sectionTitle('Produk Bisnis'),
              _kategoriGrid(),
              const SizedBox(height: 8),
              _sectionTitle('Rekomendasi untuk Anda'),
              _productCard('Teh Botol Sosro', 'Minuman Segar', 'Rp 6.000', 'assets/images/tehbotol.jpeg'),
              const SizedBox(height: 12),
              _productCard('Indomie Goreng', 'Mie Instan Favorit', 'Rp 3.500', 'assets/images/indomiegoreng.jpeg'),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(       // home, profile
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }

  // 🔹 Widget: Search Bar
  Widget _searchBar() => Container(
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4)],
        ),
        child: const TextField(
          decoration: InputDecoration(
            hintText: 'Cari produk di Klik Monamart...',
            prefixIcon: Icon(Icons.search, color: Colors.grey),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 10),
          ),
        ),
      );

  // 🔹 Widget: Judul Section
  Widget _sectionTitle(String title) => Padding(
        padding: const EdgeInsets.only(top: 15, bottom: 10),
        child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
      );

  // 🔹 Widget: Saldo & Poin
  Widget _saldoSection() => Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(colors: [Colors.white.withOpacity(0.8), Colors.blue[50]!]),
          boxShadow: [BoxShadow(color: Colors.blue.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 3))],
        ),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _SaldoItem(icon: Icons.account_balance_wallet, title: "Saldo i.saku", color: Colors.blue),
            _SaldoItem(icon: Icons.stars, title: "Poin IGR", color: Colors.orange),
            _SaldoItem(icon: Icons.payment, title: "Saldo Klik", color: Colors.green),
          ],
        ),
      );

  // 🔹 Widget: Banner Promo
  Widget _promoSection() => SizedBox(
        height: 160,
        child: PageView(
          controller: _bannerController,
          children: const [
            _PromoBanner('assets/images/unilever.jpeg', 'Diskon hingga 10%!'),
            _PromoBanner('assets/images/avatar.jpeg', 'Gratis Ongkir Hari Ini'),
            _PromoBanner('assets/images/avatar.jpeg', 'Promo Produk UMKM'),
          ],
        ),
      );

  // 🔹 Widget: Grid Kategori
  Widget _kategoriGrid() => GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 6),
        crossAxisCount: 4,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        clipBehavior: Clip.none,
        children: const [
          _Category('Mitra\nIndogrosir', Icons.store, Colors.blue),
          _Category('Keanggotaan', Icons.people, Colors.red),
          _Category('Stock Point', Icons.inventory, Colors.green),
          _Category('Toko Mitra', Icons.shop, Colors.orange),
          _Category('Kategori', Icons.category, Colors.purple),
          _Category('Produk\nUMKM', Icons.local_offer, Colors.teal),
          _Category('Kosmetik', Icons.brush, Colors.pink),
          _Category('Minuman', Icons.local_drink, Colors.indigo),
        ],
      );

  // 🔹 Widget: Produk
  Widget _productCard(String title, String subtitle, String price, String imagePath) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6, offset: const Offset(0, 3))],
        ),
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(imagePath, width: 70, height: 70, fit: BoxFit.cover),  // agar gamba pas diareanya
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                  const SizedBox(height: 4),
                  Text(price, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const Icon(Icons.add_shopping_cart, color: Colors.blue), // icon keranjang
          ],
        ),
      );
}

// 🔸 Widget Kecil : saldo. i.saku point IGR dll
class _SaldoItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  const _SaldoItem({required this.icon, required this.title, required this.color});

  @override
  Widget build(BuildContext context) => Column(
        children: [
          CircleAvatar(radius: 24, backgroundColor: color.withOpacity(0.15), child: Icon(icon, color: color, size: 26)),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 13)),
        ],
      );
}
// banner promo
class _PromoBanner extends StatelessWidget {
  final String image, caption;
  const _PromoBanner(this.image, this.caption);

  @override
  Widget build(BuildContext context) => Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.asset(image, fit: BoxFit.cover)),  // motong foto agar mengikuti panjang nya, ujung melengkung 12 px
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                colors: [Colors.black.withOpacity(0.3), Colors.transparent],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(caption,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
            ),
          ),
        ],
      );
}
// produk bisnis ,enampikan icon & nama kategori : mitra, kosmetik dll
class _Category extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  const _Category(this.title, this.icon, this.color);

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5, offset: const Offset(0, 3))],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(radius: 22, backgroundColor: color.withOpacity(0.1), child: Icon(icon, color: color, size: 25)),
            const SizedBox(height: 6),
            Text(title, textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
          ],
        ),
      );
}
