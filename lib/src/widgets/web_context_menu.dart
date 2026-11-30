import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:url_launcher/link.dart';

/// Wraps a clickable navigation widget with Flutter's [Link] on Web so
/// right-clicking shows the native browser context menu ("Open link in new tab",
/// "Open link in new window", "Copy link address", etc.), while preserving
/// normal left-click behavior.
class WebContextMenuLink extends StatelessWidget {
  final String? routePath;
  final String? url;
  final String? label;
  final Widget child;

  const WebContextMenuLink({
    super.key,
    this.routePath,
    this.url,
    this.label,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) return child;

    final raw = (url != null && url!.trim().isNotEmpty)
        ? url!.trim()
        : (routePath ?? '').trim();
    if (raw.isEmpty) return child;

    final uri = Uri.tryParse(raw);
    if (uri == null) return child;

    return Link(
      uri: uri,
      target: LinkTarget.self,
      builder: (context, followLink) => child,
    );
  }
}
