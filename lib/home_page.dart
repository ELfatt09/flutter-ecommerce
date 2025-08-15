import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:badges/badges.dart' as badges;
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_application_2/models/product.dart';
import 'package:flutter_application_2/product_detail_page.dart';
import 'package:flutter_application_2/cart_page.dart';
import 'package:flutter_application_2/profile_page.dart';
import 'package:flutter_application_2/chat_list_page.dart';
import 'package:flutter_application_2/widgets/category_card.dart';
import 'package:flutter_application_2/widgets/product_card.dart';

/*
Widget HomePage adalah halaman utama aplikasi e-commerce yang menampilkan:
- AppBar dengan tombol search dan cart
- Daftar kategori produk
- Daftar produk best selling
- Bottom navigation bar dengan efek melengkung
*/

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  // Daftar produk best selling (data dummy)
  final List<Product> bestSellingProducts = [
    Product(
      id: '1',
      name: 'Summer T-Shirt',
      price: 29.99,
      image: 'assets/images/tshirt.jpg',
      rating: 4.5,
      description: 'Comfortable cotton t-shirt for summer',
    ),
    Product(
      id: '2',
      name: 'Sneakers',
      price: 79.99,
      image: 'assets/images/sneakers.jpg',
      rating: 4.2,
      description: 'Stylish sneakers for everyday use',
    ),
    Product(
      id: '3',
      name: 'Laptop',
      price: 999.99,
      image: 'assets/images/laptop.jpg',
      rating: 4.8,
      description: 'Powerful laptop for work and play',
    ),
    Product(
      id: '4',
      name: 'Smartphone',
      price: 899.99,
      image: 'assets/images/smartphone.jpg',
      rating: 4.9,
      description: 'High-tech smartphone with advanced features',
    ),
    Product(
      id: '5',
      name: 'Headphones',
      price: 149.99,
      image: 'assets/images/headphones.jpg',
      rating: 4.7,
      description: 'Comfortable and durable headphones for music lovers',
    ),
  ];

  // <-- FIX: gunakan getter supaya _pages selalu siap sebelum build()
  List<Widget> get _pages => [
        HomeScreen(
          bestSellingProducts: bestSellingProducts,
          onCartPressed: () {
            setState(() {
              _currentIndex = 2; // pindah ke Cart tab
            });
          },
        ),
        const ChatListPage(),
        const CartPage(),
        const ProfilePage(),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Body: IndexedStack supaya tiap halaman mempertahankan state dan bottom nav tetap nempel
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),

      // Bottom Navigation Bar dengan efek melengkung
      bottomNavigationBar: CurvedNavigationBar(
        index: _currentIndex, // Indeks aktif
        height: 60.0, // Tinggi navigation bar
        items: const [
          Icon(Icons.home, size: 30, color: Colors.white),
          Icon(Icons.chat, size: 30, color: Colors.white),
          Icon(Icons.shopping_cart, size: 30, color: Colors.white),
          Icon(Icons.person, size: 30, color: Colors.white),
        ],
        color: Colors.orange, // Warna background
        buttonBackgroundColor: Colors.orange, // Warna tombol aktif
        backgroundColor: Colors.transparent, // Warna background transparan
        animationCurve: Curves.easeInOut, // Jenis animasi
        animationDuration: const Duration(milliseconds: 300), // Durasi animasi
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}

/// HomeScreen sekarang jadi widget terpisah (mengandung AppBar + konten)
class HomeScreen extends StatelessWidget {
  final VoidCallback onCartPressed;
  final List<Product> bestSellingProducts;

  const HomeScreen({
    Key? key,
    required this.onCartPressed,
    required this.bestSellingProducts,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar: Bagian atas halaman yang berisi judul dan action buttons
      appBar: AppBar(
        title: const Text('Discover'), // Judul halaman
        actions: [
          // Tombol search
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),

          // Tombol cart dengan badge (notifikasi jumlah item)
          IconButton(
            icon: badges.Badge(
              badgeContent: const Text(
                '3', // Jumlah item di cart (dummy)
                style: TextStyle(color: Colors.white),
              ),
              child: const Icon(Icons.shopping_cart),
            ),
            onPressed: onCartPressed, // pindah ke tab Cart tanpa push
          ),
        ],
      ),

      // Body: Konten utama halaman
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Categories',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    CategoryCard(
                      title: 'Outfit',
                      icon: Icons.people,
                      color: Colors.orange,
                    ),
                    CategoryCard(
                      title: 'Electronics',
                      icon: Icons.electrical_services,
                      color: Colors.orange,
                    ),
                    CategoryCard(
                      title: 'Home',
                      icon: Icons.home,
                      color: Colors.orange,
                    ),
                    CategoryCard(
                      title: 'Kitchen',
                      icon: Icons.kitchen,
                      color: Colors.orange,
                    ),
                    CategoryCard(
                      title: 'Sports',
                      icon: Icons.sports,
                      color: Colors.orange,
                    ),
                    CategoryCard(
                      title: 'Gaming',
                      icon: Icons.videogame_asset,
                      color: Colors.orange,
                    )
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Best Selling',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.7,
                ),
                itemCount: bestSellingProducts.length,
                itemBuilder: (context, index) {
                  return ProductCard(
                    product: bestSellingProducts[index],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailPage(
                            product: bestSellingProducts[index],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}