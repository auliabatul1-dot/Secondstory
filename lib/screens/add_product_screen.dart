import 'package:material_ui/material_ui.dart';
import '../services/services.dart';
import '../widgets/widgets.dart';
import 'package:thrift_aulia/utils/gambar_helper.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});
  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  static const categories = ['Kemeja', 'Jaket', 'Kaos', 'Celana'];

  final _key = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _size = TextEditingController();
  final _price = TextEditingController();
  final _stock = TextEditingController();
  final _desc = TextEditingController();
  String? _gambar; // path foto yang dipilih dari galeri
  String _category = categories.first;
  bool _saving = false;

  @override
  void dispose() {
    for (final c in [_name, _size, _price, _stock, _desc]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _required(String? v, String label) =>
      (v == null || v.trim().isEmpty) ? '$label wajib diisi' : null;

  String? _number(String? v, String label) {
    final n = int.tryParse((v ?? '').trim());
    if (n == null) return '$label harus berupa angka';
    if (n < 1) return '$label minimal 1';
    return null;
  }

  Future<void> _pilihFoto() async {
    final hasil = await pilihGambar();
    if (hasil != null) setState(() => _gambar = hasil);
  }

  Future<void> _save() async {
    FocusScope.of(context).unfocus();
    if (!_key.currentState!.validate()) return;
    final messenger = ScaffoldMessenger.of(context);
    final nav = Navigator.of(context);
    setState(() => _saving = true);
    try {
      await LocalProducts.add(
        name: _name.text.trim(),
        category: _category,
        size: _size.text.trim(),
        price: int.parse(_price.text.trim()),
        stock: int.parse(_stock.text.trim()),
        description: _desc.text.trim(),
        image: _gambar ?? '',
      );
      messenger.showSnackBar(const SnackBar(content: Text('Produk berhasil ditambahkan.')));
      nav.pop();
    } catch (e) {
      if (mounted) setState(() => _saving = false);
      messenger.showSnackBar(SnackBar(content: Text('Produk gagal disimpan: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Produk')),
      body: Form(
        key: _key,
        child: ListView(padding: const EdgeInsets.all(16), children: [
          TextFormField(
            controller: _name,
            decoration: const InputDecoration(labelText: 'Nama produk'),
            validator: (v) => _required(v, 'Nama produk'),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _category,
            decoration: const InputDecoration(labelText: 'Kategori'),
            items: [for (final c in categories) DropdownMenuItem(value: c, child: Text(c))],
            onChanged: (v) => setState(() => _category = v ?? _category),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _size,
            decoration: const InputDecoration(labelText: 'Ukuran (mis. M, L, XL, 30)'),
            validator: (v) => _required(v, 'Ukuran'),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _price,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Harga (Rp)'),
            validator: (v) => _number(v, 'Harga'),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _stock,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Stok'),
            validator: (v) => _number(v, 'Stok'),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _desc,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'Deskripsi'),
            validator: (v) => _required(v, 'Deskripsi'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _saving ? null : _pilihFoto,
            icon: const Icon(Icons.photo_library_outlined),
            label: Text(_gambar == null ? 'Pilih foto dari galeri' : 'Ganti foto'),
          ),
          if (_gambar != null) ...[
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                height: 180,
                width: double.infinity,
                child: ProductImage(_gambar!, radius: 0),
              ),
            ),
          ],
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: Text(_saving ? 'Menyimpan...' : 'Simpan produk'),
          ),
        ]),
      ),
    );
  }
}