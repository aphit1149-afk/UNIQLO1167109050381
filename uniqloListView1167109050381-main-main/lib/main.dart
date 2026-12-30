import 'package:flutter/material.dart';
import 'model/Uniqulo.dart';

void main() => runApp(const UniqloListApp());

class UniqloListApp extends StatelessWidget {
  const UniqloListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UNIQLO LifeWear',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE60012)),
        fontFamily: 'Roboto',
      ),
      home: const ProductListPage(),
    );
  }
}

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  final TextEditingController searchController = TextEditingController();
  String selectedCategory = 'All';
  final Set<int> favorites = {};
  final List<String> categories = ['All', 'Women', 'Men', 'Kids', 'Accessories', 'Sale'];

  List<Uniqulo> get visibleProducts => Uniqulo.samples.where((item) {
    final matchesSearch = item.title.toLowerCase().contains(searchController.text.toLowerCase());
    final matchesCategory = selectedCategory == 'All' || item.category == selectedCategory;
    return matchesSearch && matchesCategory;
  }).toList();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final products = visibleProducts;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        titleSpacing: 16,
        title: Row(
          children: [
            Container(
              width: 48, height: 48, color: const Color(0xFFE60012),
              alignment: Alignment.center,
              child: const Text('UNI\nQLO', textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 17, height: .9, fontWeight: FontWeight.w900)),
            ),
            const SizedBox(width: 12),
            const Text('LifeWear', style: TextStyle(color: Colors.black, fontSize: 21, fontWeight: FontWeight.w600)),
          ],
        ),
        actions: [
          IconButton(onPressed: () => searchController.selection = TextSelection(baseOffset: 0, extentOffset: searchController.text.length),
            icon: const Icon(Icons.search, color: Colors.black, size: 27)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black, size: 25)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.menu, color: Colors.black, size: 27)),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              child: TextField(
                controller: searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search UNIQLO',
                  prefixIcon: const Icon(Icons.search, color: Colors.black54),
                  filled: true, fillColor: const Color(0xFFF2F2F2),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: BorderSide.none),
                ),
              ),
            ),
            SizedBox(
              height: 48,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 9),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final active = selectedCategory == category;
                  return ChoiceChip(
                    label: Text(category),
                    selected: active,
                    onSelected: (_) => setState(() => selectedCategory = category),
                    selectedColor: Colors.black,
                    backgroundColor: const Color(0xFFF2F2F2),
                    side: BorderSide.none,
                    labelStyle: TextStyle(color: active ? Colors.white : Colors.black, fontWeight: FontWeight.w500),
                    padding: const EdgeInsets.symmetric(horizontal: 9),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: products.isEmpty
                ? const Center(child: Text('No products found'))
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                    itemCount: products.length,
                    separatorBuilder: (_, __) => const Divider(height: 12, color: Color(0xFFE7E7E7)),
                    itemBuilder: (context, index) {
                      final item = products[index];
                      final originalIndex = Uniqulo.samples.indexOf(item);
                      final isFavorite = favorites.contains(originalIndex);
                      return SizedBox(
                        height: 128,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(3),
                              child: Image.asset(item.imageUrl, width: 116, height: 116, fit: BoxFit.cover),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.title, maxLines: 2, overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.black)),
                                  const SizedBox(height: 5),
                                  Text(item.category, style: const TextStyle(fontSize: 13, color: Colors.black54)),
                                  const SizedBox(height: 7),
                                  Text('฿${item.price.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => ',')}',
                                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.black)),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () => setState(() {
                                if (isFavorite) { favorites.remove(originalIndex); } else { favorites.add(originalIndex); }
                              }),
                              icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border,
                                color: isFavorite ? const Color(0xFFE60012) : Colors.black, size: 25),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        height: 68, backgroundColor: Colors.white, indicatorColor: Colors.transparent,
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home, color: Color(0xFFE60012)), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.grid_view_outlined), label: 'Category'),
          NavigationDestination(icon: Icon(Icons.favorite_border), label: 'Favorites'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'My Page'),
        ],
      ),
    );
  }
}
