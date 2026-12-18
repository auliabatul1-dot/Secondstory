import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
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
    late Future<List<Product>> products = ApiService.fetchAll();
  String query = '', category = 'Semua';

  void open(Widget page) => Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  void reload() => setState(() {
                products = ApiService.fetchAll();
      });

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
            title: const Text('Second Story', style: TextStyle(fontWeight: FontWeight.bold)),
            actions: [
              IconButton(onPressed: reload, icon: const Icon(Icons.refresh)),
              IconButton(
                  onPressed: () => open(const CartScreen()),
                  icon: Badge(
                      label: Text('${context.watch<CartProvider>().count}'),
                      child: const Icon(Icons.shopping_cart_outlined))),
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
                padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
                child: TextField(
                    decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search), hintText: 'Cari baju'),
                    onChanged: (v) => setState(() => query = v)),
              ),
              SizedBox(
                height: 44,
                child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    children: [
                      for (final c in {'Semua', ...all.map((p) => p.category)})
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                              label: Text(c),
                              selected: c == category,
                              onSelected: (_) => setState(() => category = c)),
                        ),
                    ]),
              ),
              Expanded(
                child: shown.isEmpty
                    ? const Message('Tidak ada baju yang cocok.')
                    : GridView.builder(
                        padding: const EdgeInsets.all(12),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio: 0.72),
                        itemCount: shown.length,
                        itemBuilder: (_, i) {
                          final p = shown[i];
                          return InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () => open(DetailScreen(p)),
                            child: Card(
                              clipBehavior: Clip.antiAlias,
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Expanded(
                                  child: Stack(fit: StackFit.expand, children: [
                                    ProductImage(p.image, radius: 0),
                                    Positioned(top: 8, left: 8, child: Tag('Ukuran ${p.size}')),
                                  ]),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(10),
                                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                    Text(p.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(fontWeight: FontWeight.w600)),
                                    Text(p.category, style: const TextStyle(color: Colors.black54)),
                                    const SizedBox(height: 4),
                                    Text(rupiah(p.price),
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Theme.of(context).colorScheme.primary)),
                                  ]),
                                ),
                              ]),
                            ),
                          );
                        }),
              ),
            ]);
          },
        ),
      );
}
