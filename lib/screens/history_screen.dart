
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/providers.dart';
import '../widgets/widgets.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  Future<void> confirmDelete(BuildContext context, int id) async {
    final provider = context.read<TrxProvider>();

    final yes = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Hapus transaksi ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (yes == true) await provider.delete(id);
  }

  Future<void> confirmCancel(BuildContext context, int id) async {
    final provider = context.read<TrxProvider>();

    final yes = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Batalkan pesanan ini?'),
        content: const Text(
          'Pesanan yang dibatalkan tidak dapat diproses kembali.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Tidak'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Ya, batalkan'),
          ),
        ],
      ),
    );

    if (yes == true) await provider.setStatus(id, 'Dibatalkan');
  }

  @override
  Widget build(BuildContext context) {
    final t = context.watch<TrxProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Transaksi'),
      ),
      body: t.loading
          ? const Center(child: CircularProgressIndicator())
          : t.error != null
              ? Message('Riwayat gagal dimuat.', onRetry: t.load)
              : t.mine.isEmpty
                  ? const Message('Belum ada transaksi.')
                  : ListView(
                      children: [
                        for (final x in t.mine)
                          ExpansionTile(
                            title: Text('${x.code} (${x.status})'),
                            subtitle: Text(
                              '${x.date}, ${rupiah(x.total!)}',
                            ),
                            childrenPadding: const EdgeInsets.all(16),
                            children: [
                              Text(
                                '${x.items}\n'
                                '${x.name}, ${x.phone}\n'
                                '${x.address}\n'
                                '${x.payment}',
                              ),

                              OverflowBar(
                                alignment: MainAxisAlignment.center,
                                children: [
                                  // IKON EDIT
                                  if (x.status != 'Selesai' &&
                                      x.status != 'Dibatalkan')
                                    PopupMenuButton<String>(
                                      tooltip: 'Edit transaksi',
                                      icon: const Icon(
                                        Icons.edit_outlined,
                                        color: Colors.green,
                                      ),
                                      onSelected: (value) {
                                        if (value == 'batal') {
                                          confirmCancel(context, x.id!);
                                        } else if (value == 'selesai') {
                                          t.finish(x.id!);
                                        }
                                      },
                                      itemBuilder: (context) => [
                                        if (x.status == 'Diproses')
                                          const PopupMenuItem(
                                            value: 'batal',
                                            child: Text(
                                              'Batalkan pesanan',
                                            ),
                                          ),
                                        const PopupMenuItem(
                                          value: 'selesai',
                                          child: Text(
                                            'Tandai selesai',
                                          ),
                                        ),
                                      ],
                                    ),

                                  // IKON HAPUS
                                  IconButton(
                                    tooltip: 'Hapus transaksi',
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: Colors.red,
                                    ),
                                    onPressed: () {
                                      confirmDelete(context, x.id!);
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                      ],
                    ),
    );
  }
}
