import 'package:flutter/material.dart';

class ProductImage extends StatelessWidget {
  final String url;
  final double size;
  const ProductImage(this.url, {super.key, this.size = 64});
  @override
  Widget build(BuildContext context) => Image.network(url,
      width: size, height: size, fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Icon(Icons.checkroom, size: size));
}

class Message extends StatelessWidget {
  final String text;
  final VoidCallback? onRetry;
  const Message(this.text, {super.key, this.onRetry});
  @override
  Widget build(BuildContext context) => Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(text, textAlign: TextAlign.center),
          if (onRetry != null) FilledButton(onPressed: onRetry, child: const Text('Coba Lagi')),
        ]),
      );
}
