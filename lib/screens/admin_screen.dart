import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/providers.dart';
import '../widgets/widgets.dart';
import 'add_product_screen.dart';
import 'manage_products_screen.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

    static const statuses = ['Diproses', 'Dikirim', 'Selesai', 'Dibatalkan'];

  Future<void> confirmDelete(BuildContext context, int id) async {
    final provider = context.read<TrxProvider>();
    final yes = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(title: const Text('Hapus pesanan ini?'), actions: [
              TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Batal')),
              FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Hapus')),
            ]));
    if (yes == true) await provider.delete(id);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.watch<TrxProvider>();
        final income = t.list
        .where((x) => x.status != 'Dibatalkan')
        .fold<int>(0, (s, x) => s + (x.total ?? 0));
    final open = t.list.where((x) => x.status != 'Selesai' && x.status != 'Dibatalkan').length;
    
    return Scaffold(
      appBar: AppBar(title: const Text('Panel Admin'), actions: [
       IconButton(
  tooltip: 'Kelola produk',
  onPressed: () => Navigator.push(context,
      MaterialPageRoute(builder: (_) => const ManageProductsScreen())),
  icon: const Icon(Icons.inventory_2_outlined),
),
        IconButton(onPressed: t.load, icon: const Icon(Icons.refresh)),
        IconButton(onPressed: () => FirebaseAuth.instance.signOut(), icon: const Icon(Icons.logout)),
      ]),
          floatingActionButton: FloatingActionButton.extended(
      onPressed: () => Navigator.push(
          context, MaterialPageRoute(builder: (_) => const AddProductScreen())),
      icon: const Icon(Icons.add),
      label: const Text('Tambah produk'),
    ),
      body: t.loading
          ? const Center(child: CircularProgressIndicator())
          : t.error != null
              ? Message('Pesanan gagal dimuat.', onRetry: t.load)
              : ListView(padding: const EdgeInsets.all(12), children: [
                  Row(spacing: 8, children: [
                    for (final (label, value) in [
                      ('Pesanan', '${t.list.length}'),
                      ('Belum selesai', '$open'),
                      ('Pendapatan', rupiah(income)),
                    ])
                      Expanded(
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(children: [
                              Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
                              Text(label, style: const TextStyle(fontSize: 12)),
                            ]),
                          ),
                        ),
                      ),
                  ]),
                  const SizedBox(height: 12),
                  if (t.list.isEmpty) const Padding(padding: EdgeInsets.all(32), child: Message('Belum ada pesanan masuk.')),
                  for (final x in t.list)
                    Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(x.code, style: const TextStyle(fontWeight: FontWeight.bold)),
                          Text('${x.date}, ${rupiah(x.total ?? 0)}'),
                          Text('${x.items}\nPemesan: ${x.name} (${x.user.isEmpty ? 'tanpa akun' : x.user})\n${x.phone}, ${x.address}\n${x.payment}'),
                          Row(children: [
                            const Text('Status: '),
                            DropdownButton<String>(
                              value: statuses.contains(x.status) ? x.status : statuses.first,
                              items: [for (final s in statuses) DropdownMenuItem(value: s, child: Text(s))],
                              onChanged: (v) => v == null ? null : t.setStatus(x.id!, v),
                            ),
                            const Spacer(),
                            IconButton(onPressed: () => confirmDelete(context, x.id!), icon: const Icon(Icons.delete_outline)),
                          ]),
                        ]),
                      ),
                    ),
                ]),
    );
  }
}
