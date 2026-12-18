import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/models.dart';

class ApiService {
  // GANTI dengan URL raw products.json di repositori GitHub Anda
  static const url =
      'https://raw.githubusercontent.com/auliabatul1-dot/uas-mobile-701240076-secondstory/main/api/products.json';

  static Future<List<Product>> fetchProducts() async {
    final res = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 10));
    if (res.statusCode != 200) throw Exception('HTTP ${res.statusCode}');
    return (jsonDecode(res.body) as List).map((e) => Product.fromJson(e)).toList();
  }
}

class DbService {
  static Database? _db;
  static Future<Database> get db async => _db ??= await openDatabase(
        join(await getDatabasesPath(), 'thrift.db'),
        version: 2,
        onCreate: (d, _) => d.execute(
            'CREATE TABLE trx(id INTEGER PRIMARY KEY AUTOINCREMENT, code TEXT, date TEXT, '
            'items TEXT, total INTEGER, status TEXT, name TEXT, phone TEXT, address TEXT, payment TEXT, user TEXT)'),
        onUpgrade: (d, old, _) async {
          if (old < 2) await d.execute("ALTER TABLE trx ADD COLUMN user TEXT DEFAULT ''");
        },
      );
}
