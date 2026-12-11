import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/providers.dart';
import '../widgets/widgets.dart';

class DetailScreen extends StatelessWidget {
  final Product p;
  const DetailScreen(this.p, {super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(p.name)),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Center(child: ProductImage(p.image, size: 280)),
          const SizedBox(height: 16),
          Text(p.name, style: Theme.of(context).textTheme.headlineSmall),
          Text(rupiah(p.price), style: Theme.of(context).textTheme.titleLarge),
          Text('Kategori: ${p.category}\nUkuran: ${p.size}\nStok: ${p.stock}\n\n${p.description}'),
          const SizedBox(height: 24),
          FilledButton(
              onPressed: () {
                final ok = context.read<CartProvider>().add(p);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(ok ? 'Masuk keranjang' : 'Stok sudah habis di keranjang')));
              },
              child: const Text('Tambah ke Keranjang')),
        ]),
      );
}
