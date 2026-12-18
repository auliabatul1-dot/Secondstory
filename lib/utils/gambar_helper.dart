import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Membuka galeri dan mengembalikan teks yang disimpan di kolom "image" produk.
Future<String?> pilihGambar() async {
  final picked = await ImagePicker().pickImage(
    source: ImageSource.gallery,
    maxWidth: 1080,
    imageQuality: 80,
  );
  if (picked == null) return null;

  if (kIsWeb) {
    final bytes = await picked.readAsBytes();
    return 'data:image/jpeg;base64,${base64Encode(bytes)}';
  }
  final dir = await getApplicationDocumentsDirectory();
  final nama =
      '${DateTime.now().millisecondsSinceEpoch}${p.extension(picked.path)}';
  final saved = await File(picked.path).copy(p.join(dir.path, nama));
  return saved.path;
}