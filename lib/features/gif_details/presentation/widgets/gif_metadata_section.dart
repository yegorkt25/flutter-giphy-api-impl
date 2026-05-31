import 'package:flutter/material.dart';
import 'package:giphy_client/giphy_client.dart';

class GifMetadataSection extends StatelessWidget {
  final Gif gif;

  const GifMetadataSection({super.key, required this.gif});

  String? get _sourceUrl => gif.source ?? gif.sourcePostUrl;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final sourceUrl = _sourceUrl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          gif.title?.isNotEmpty == true ? gif.title! : 'Untitled',
          style: theme.titleLarge,
        ),
        const SizedBox(height: 16),
        if (gif.username != null && gif.username!.isNotEmpty)
          _InfoRow(label: 'Username', value: gif.username!),
        if (gif.rating != null && gif.rating!.isNotEmpty)
          _InfoRow(label: 'Rating', value: gif.rating!),
        if (sourceUrl != null && sourceUrl.isNotEmpty)
          _InfoRow(label: 'Source', value: sourceUrl),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: theme.labelLarge?.copyWith(color: theme.bodySmall?.color),
            ),
          ),
          Expanded(child: Text(value, style: theme.bodyMedium)),
        ],
      ),
    );
  }
}
