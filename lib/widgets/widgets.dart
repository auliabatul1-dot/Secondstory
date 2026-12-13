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
    final placeholder = Container(
        width: size ?? double.infinity,
        height: size ?? double.infinity,
        color: const Color(0xFFE6DDCF),
        child: const Icon(Icons.checkroom, color: Colors.black38));
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Image.network(full,
          width: size ?? double.infinity,
          height: size ?? double.infinity,
          fit: BoxFit.cover,
          loadingBuilder: (_, child, p) => p == null ? child : placeholder,
          errorBuilder: (_, _, _) => placeholder),
    );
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

