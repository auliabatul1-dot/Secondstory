import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/models.dart';

class ApiService {
  // URL raw products.json di repositori GitHub
  static const url =
      'https://raw.githubusercontent.com/auliabatul1-dot/uas-mobile-701240076-secondstory/main/api/products.json';

  static Future<List<Product>> fetchProducts() async {
    final res = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 10));
    if (res.statusCode != 200) throw Exception('HTTP ${res.statusCode}');
    return (jsonDecode(res.body) as List).map((e) => Product.fromJson(e)).toList();
  }

  // Katalog REST API digabung dengan produk yang ditambah admin.
  static Future<List<Product>> fetchAll() async {
    final remote = await fetchProducts();
    final local = await LocalProducts.all();
    return [...local, ...remote];
  }
}

class DbService {
  static Database? _db;

  static const _productsSql =
      'CREATE TABLE products(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, category TEXT, '
      'size TEXT, price INTEGER, stock INTEGER, description TEXT, image TEXT)';

  static Future<Database> get db async => _db ??= await openDatabase(
        join(await getDatabasesPath(), 'thrift.db'),
        version: 3,
        onCreate: (d, _) async {
          await d.execute(
              'CREATE TABLE trx(id INTEGER PRIMARY KEY AUTOINCREMENT, code TEXT, date TEXT, '
              'items TEXT, total INTEGER, status TEXT, name TEXT, phone TEXT, address TEXT, payment TEXT, user TEXT)');
          await d.execute(_productsSql);
        },
        onUpgrade: (d, old, _) async {
          if (old < 2) await d.execute("ALTER TABLE trx ADD COLUMN user TEXT DEFAULT ''");
          if (old < 3) await d.execute(_productsSql);
        },
      );
}

class LocalProducts {
  // Supaya id produk lokal tidak bentrok dengan id dari REST API.
  static const idOffset = 1000;

  static Future<List<Product>> all() async {
    final rows = await (await DbService.db).query('products', orderBy: 'id DESC');
    return rows
        .map((m) => Product(
            id: idOffset + (m['id'] as int),
            name: m['name'] as String,
            category: m['category'] as String,
            size: m['size'] as String,
            price: m['price'] as int,
            stock: m['stock'] as int,
            description: m['description'] as String,
            image: m['image'] as String))
        .toList();
        
  }

  static Future<void> add({
    required String name,
    required String category,
    required String size,
    required int price,
    required int stock,
    required String description,
    required String image,
  }) async {
    await (await DbService.db).insert('products', {
      'name': name,
      'category': category,
      'size': size,
      'price': price,
      'stock': stock,
      'description': description,
      'image': image,
    });
  }
    static Future<void> delete(int productId) async {
    await (await DbService.db).delete('products',
        where: 'id = ?', whereArgs: [productId - idOffset]);
  }
}