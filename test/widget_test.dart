import 'package:flutter_test/flutter_test.dart';
import 'package:thrift_aulia/models/models.dart';
import 'package:thrift_aulia/providers/providers.dart';

void main() {
  test('keranjang menghitung total dan membatasi stok', () {
    const p = Product(id: 1, name: 'Kemeja', category: 'Kemeja', size: 'M',
        price: 40000, stock: 1, description: '-', image: '-');
    final cart = CartProvider();
    expect(cart.add(p), true);
    expect(cart.add(p), false);
    expect(cart.total, 40000);
    expect(rupiah(cart.total), 'Rp40.000');
  });
}
