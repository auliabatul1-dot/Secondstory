import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/providers.dart';
import '../widgets/widgets.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang')),
      body: cart.items.isEmpty
          ? const Message('Keranjang kosong. Pilih baju dari katalog.')
          : ListView(children: [
              for (final (p, q) in cart.items)
                ListTile(
                  leading: ProductImage(p.image, size: 52),
                  title: Text(p.name),
                  subtitle: Text('${rupiah(p.price)} x $q'),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(onPressed: () => cart.decrease(p), icon: const Icon(Icons.remove)),
                    IconButton(
                        onPressed: q < p.stock ? () => cart.add(p) : null,
                        icon: const Icon(Icons.add)),
                    IconButton(onPressed: () => cart.remove(p), icon: const Icon(Icons.delete)),
                  ]),
                ),
            ]),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
              onPressed: cart.items.isEmpty
                  ? null
                  : () => Navigator.push(
                      context, MaterialPageRoute(builder: (_) => const CheckoutScreen())),
              child: Text('Checkout ${rupiah(cart.total)}')),
        ),
      ),
    );
  }
}
