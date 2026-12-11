import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/providers.dart';
import '../services/services.dart';
import '../widgets/widgets.dart';
import 'cart_screen.dart';
import 'detail_screen.dart';
import 'history_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Product>> products = ApiService.fetchProducts();
  String query = '', category = 'Semua';

  void open(Widget page) => Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  void reload() => setState(() {
        products = ApiService.fetchProducts();
      });

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Thrift Aulia'), actions: [
          IconButton(onPressed: reload, icon: const Icon(Icons.refresh)),
          IconButton(
              onPressed: () => open(const CartScreen()),
              icon: Badge(
                  label: Text('${context.watch<CartProvider>().count}'),
                  child: const Icon(Icons.shopping_cart))),
          IconButton(onPressed: () => open(const HistoryScreen()), icon: const Icon(Icons.history)),
          IconButton(
              onPressed: () {
                context.read<CartProvider>().clear();
                FirebaseAuth.instance.signOut();
              },
              icon: const Icon(Icons.logout)),
        ]),
        body: FutureBuilder<List<Product>>(
          future: products,
          builder: (_, s) {
            if (s.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (s.hasError) {
              return Message('Katalog gagal dimuat. Periksa koneksi internet.', onRetry: reload);
            }
            final all = s.data!;
            if (all.isEmpty) return const Message('Belum ada baju. Cek lagi nanti.');
            final shown = all
                .where((p) =>
                    p.name.toLowerCase().contains(query.toLowerCase()) &&
                    (category == 'Semua' || p.category == category))
                .toList();
            return Column(children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                    decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search), hintText: 'Cari baju'),
                    onChanged: (v) => setState(() => query = v)),
              ),
              Wrap(spacing: 8, children: [
                for (final c in {'Semua', ...all.map((p) => p.category)})
                  ChoiceChip(
                      label: Text(c),
                      selected: c == category,
                      onSelected: (_) => setState(() => category = c)),
              ]),
              Expanded(
                child: shown.isEmpty
                    ? const Message('Tidak ada baju yang cocok.')
                    : ListView(children: [
                        for (final p in shown)
                          ListTile(
                              leading: ProductImage(p.image, size: 56),
                              title: Text(p.name),
                              subtitle: Text('${p.category}, ukuran ${p.size}'),
                              trailing: Text(rupiah(p.price)),
                              onTap: () => open(DetailScreen(p))),
                      ]),
              ),
            ]);
          },
        ),
      );
}
