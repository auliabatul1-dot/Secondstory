import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import '../services/services.dart';

class ProductImage extends StatelessWidget {
  final String url;
  final double? size;
  final double radius;
  const ProductImage(this.url, {super.key, this.size, this.radius = 12});

  String get full => url.startsWith('http')
      ? url
      : ApiService.url.substring(0, ApiService.url.lastIndexOf('/') + 1) + url;

  @override
  Widget build(BuildContext context) {
    final w = size ?? double.infinity;
    final placeholder = Container(
        width: w,
        height: w,
        color: const Color(0xFFE6DDCF),
        child: const Icon(Icons.checkroom, color: Colors.black38));

    Widget img;
    if (url.startsWith('data:')) {
      // foto dari galeri di versi web (base64)
      img = Image.memory(base64Decode(url.split(',').last),
          width: w, height: w, fit: BoxFit.cover,
          errorBuilder: (_, _, _) => placeholder);
    } else if (!kIsWeb && url.startsWith('/')) {
      // foto dari galeri di HP (path file lokal)
      img = Image.file(File(url),
          width: w, height: w, fit: BoxFit.cover,
          errorBuilder: (_, _, _) => placeholder);
    } else {
      // gambar dari REST API (GitHub)
      img = Image.network(full,
          width: w, height: w, fit: BoxFit.cover,
          loadingBuilder: (_, child, p) => p == null ? child : placeholder,
          errorBuilder: (_, _, _) => placeholder);
    }
    return ClipRRect(borderRadius: BorderRadius.circular(radius), child: img);
  }
}

class Tag extends StatelessWidget {
  final String text;
  const Tag(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
          color: const Color(0xFFCFE3D6), borderRadius: BorderRadius.circular(8)),
      child: Text(text, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)));
}

class Message extends StatelessWidget {
  final String text;
  final VoidCallback? onRetry;
  const Message(this.text, {super.key, this.onRetry});
  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, spacing: 12, children: [
            const Icon(Icons.checkroom, size: 48, color: Colors.black38),
            Text(text, textAlign: TextAlign.center),
            if (onRetry != null) FilledButton(onPressed: onRetry, child: const Text('Coba Lagi')),
          ]),
        ),
      );
}