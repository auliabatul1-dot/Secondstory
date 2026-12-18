class Product {
  final int id, price, stock;
  final String name, category, size, description, image;
  const Product({required this.id, required this.name, required this.category,
      required this.size, required this.price, required this.stock,
      required this.description, required this.image});

  factory Product.fromJson(Map<String, dynamic> j) => Product(
      id: j['id'], name: j['name'], category: j['category'], size: j['size'],
      price: j['price'], stock: j['stock'], description: j['description'], image: j['image']);

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'category': category,
      'size': size, 'price': price, 'stock': stock, 'description': description, 'image': image};
}

class Trx {
  final int? id, total;
  final String code, date, items, status, name, phone, address, payment, user;
  const Trx({this.id, required this.code, required this.date, required this.items,
      required this.total, this.status = 'Diproses', required this.name,
      required this.phone, required this.address, required this.payment, this.user = ''});

  Map<String, dynamic> toMap() => {'id': id, 'code': code, 'date': date, 'items': items,
      'total': total, 'status': status, 'name': name, 'phone': phone,
      'address': address, 'payment': payment, 'user': user};

  factory Trx.fromMap(Map<String, dynamic> m) => Trx(
      id: m['id'], code: m['code'], date: m['date'], items: m['items'], total: m['total'],
      status: m['status'], name: m['name'], phone: m['phone'],
      address: m['address'], payment: m['payment'], user: m['user'] ?? '');
}

String rupiah(int n) =>
    'Rp${n.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => '.')}';

// Akun dengan email ini masuk sebagai admin; selain itu sebagai pelanggan.
const adminEmail = 'admin@gmail.com';
bool isAdmin(String? email) => (email ?? '').toLowerCase() == adminEmail;
