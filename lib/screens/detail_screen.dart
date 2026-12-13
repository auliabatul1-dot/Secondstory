import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/providers.dart';
import '../widgets/widgets.dart';

class DetailScreen extends StatelessWidget {
  final Product p;
  const DetailScreen(this.p, {super.key});
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Baju')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        AspectRatio(aspectRatio: 1, child: ProductImage(p.image, radius: 20)),
        const SizedBox(height: 16),
        Text(p.name, style: t.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(rupiah(p.price),
            style: t.textTheme.titleLarge
                ?.copyWith(color: t.colorScheme.primary, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Wrap(spacing: 8, children: [
          Chip(label: Text(p.category)),
          Chip(label: Text('Ukuran ${p.size}')),
          Chip(label: Text('Stok ${p.stock}')),
        ]),
        const SizedBox(height: 12),
        Text('Deskripsi', style: t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(p.description),
      ]),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
              icon: const Icon(Icons.add_shopping_cart),
              onPressed: () {
                final ok = context.read<CartProvider>().add(p);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(ok ? 'Masuk keranjang' : 'Stok sudah habis di keranjang')));
              },
              label: const Text('Tambah ke Keranjang')),
        ),
      ),
    );
  }
}
