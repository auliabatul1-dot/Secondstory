import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../services/services.dart';

class CartProvider extends ChangeNotifier {
  final Map<int, (Product, int)> _items = {};
  List<(Product, int)> get items => _items.values.toList();
  int get count => items.fold(0, (s, e) => s + e.$2);
  int get total => items.fold(0, (s, e) => s + e.$1.price * e.$2);

  bool add(Product p) {
    final qty = _items[p.id]?.$2 ?? 0;
    if (qty >= p.stock) return false;
    _items[p.id] = (p, qty + 1);
    notifyListeners();
    return true;
  }

  void decrease(Product p) {
    final qty = _items[p.id]?.$2 ?? 0;
    qty <= 1 ? _items.remove(p.id) : _items[p.id] = (p, qty - 1);
    notifyListeners();
  }

  void remove(Product p) {
    _items.remove(p.id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

class TrxProvider extends ChangeNotifier {
  List<Trx> list = [];
  // Pesanan milik pelanggan yang sedang masuk.
  List<Trx> get mine {
    final email = FirebaseAuth.instance.currentUser?.email ?? '';
    return list.where((t) => t.user == email).toList();
  }

  bool loading = false;
  String? error;

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      final rows = await (await DbService.db).query('trx', orderBy: 'id DESC');
      list = rows.map(Trx.fromMap).toList();
    } catch (e) {
      error = '$e';
    }
    loading = false;
    notifyListeners();
  }

  Future<void> add(Trx t) async {
    await (await DbService.db).insert('trx', t.toMap());
    await load();
  }

  Future<void> finish(int id) async {
    await (await DbService.db).update('trx', {'status': 'Selesai'}, where: 'id = ?', whereArgs: [id]);
    await load();
  }

  Future<void> setStatus(int id, String status) async {
    await (await DbService.db).update('trx', {'status': status}, where: 'id = ?', whereArgs: [id]);
    await load();
  }

  Future<void> delete(int id) async {
    await (await DbService.db).delete('trx', where: 'id = ?', whereArgs: [id]);
    await load();
  }
}
