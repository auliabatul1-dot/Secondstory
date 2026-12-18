import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../services/services.dart';
import '../widgets/widgets.dart';

class ManageProductsScreen extends StatefulWidget {
  const ManageProductsScreen({super.key});
  @override
  State<ManageProductsScreen> createState() => _ManageProductsScreenState();
}

class _ManageProductsScreenState extends State<ManageProductsScreen> {
  late Future<List<Product>> _future = LocalProducts.all();

  void _reload() => setState(() => _future = LocalProducts.all());

  Future<void> _hapus(Product p) async {
    final messenger = ScaffoldMessenger.of(context);
    final yes = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Hapus produk?'),
        content: Text('"${p.name}" akan dihapus permanen.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Batal')),
          FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Hapus')),
        ],
      ),
    );
    if (yes != true) return;
    await LocalProducts.delete(p.id);
    messenger.showSnackBar(const SnackBar(content: Text('Produk dihapus.')));
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Kelola Produk')),
        body: FutureBuilder<List<Product>>(
          future: _future,
          builder: (_, s) {
            if (s.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (s.hasError) {
              return Message('Produk gagal dimuat.', onRetry: _reload);
            }
            final list = s.data!;
            if (list.isEmpty) {
              return const Message('Belum ada produk yang ditambahkan admin.');
            }
            return ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: list.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (_, i) {
                final p = list[i];
                return Card(
                  child: ListTile(
                    leading: ProductImage(p.image, size: 52),
                    title: Text(p.name),
                    subtitle: Text('${p.category} • Ukuran ${p.size} • ${rupiah(p.price)} • Stok ${p.stock}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () => _hapus(p),
                    ),
                  ),
                );
              },
            );
          },
        ),
      );
}