import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/providers.dart';
import 'history_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});
  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final key = GlobalKey<FormState>();
  final name = TextEditingController(),
      phone = TextEditingController(),
      address = TextEditingController();
  String? payment;
  bool busy = false;

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
    address.dispose();
    super.dispose();
  }

  String? wajib(String? v) => (v ?? '').trim().isEmpty ? 'Wajib diisi' : null;

  Future<void> submit() async {
    if (!key.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => busy = true);
    final cart = context.read<CartProvider>();
    final now = DateTime.now();
    try {
      await context.read<TrxProvider>().add(Trx(
          code: 'TRF-${now.millisecondsSinceEpoch}',
          date: now.toString().substring(0, 16),
          items: cart.items.map((e) => '${e.$1.name} x${e.$2}').join(', '),
          total: cart.total,
          name: name.text.trim(),
          phone: phone.text,
          address: address.text.trim(),
          payment: payment!,
          user: FirebaseAuth.instance.currentUser?.email ?? ''));
      cart.clear();
      if (!mounted) return;
      Navigator.of(context).popUntil((r) => r.isFirst);
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const HistoryScreen()));
    } catch (e) {
      if (!mounted) return;
      setState(() => busy = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Pesanan gagal disimpan: $e')));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Checkout')),
        body: Form(
          key: key,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(spacing: 14, children: [
              TextFormField(
                  controller: name,
                  decoration: const InputDecoration(labelText: 'Nama pemesan'),
                  validator: wajib),
              TextFormField(
                  controller: phone,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'Nomor HP/WhatsApp'),
                  validator: (v) => RegExp(r'^(08|628)\d{7,12}$').hasMatch(v ?? '')
                      ? null
                      : 'Hanya angka, diawali 08 atau 628'),
              TextFormField(
                  controller: address,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Alamat pengiriman'),
                  validator: wajib),
              DropdownButtonFormField<String>(
                  decoration: const InputDecoration(labelText: 'Metode pembayaran'),
                  items: [
                    for (final m in ['COD', 'Transfer Bank', 'E-Wallet'])
                      DropdownMenuItem(value: m, child: Text(m))
                  ],
                  onChanged: (v) => payment = v,
                  validator: (v) => v == null ? 'Pilih metode' : null),
              const SizedBox(height: 24),
              FilledButton(onPressed: busy ? null : submit, child: const Text('Buat Pesanan')),
            ]),
          ),
        ),
      );
}
