import 'package:flutter/material.dart';

/// Brand-scoped state breakdown card shown in the Admin Dashboard.
class AdminBrandStatesCard extends StatelessWidget {
  final String title;
  final Color iconBg;
  final IconData icon;
  final Color cardColor;
  final Color strong;
  final Color subtle;
  final Map<String, int> stateCounts;

  const AdminBrandStatesCard({
    super.key,
    required this.title,
    required this.iconBg,
    required this.icon,
    required this.cardColor,
    required this.strong,
    required this.subtle,
    required this.stateCounts,
  });

  @override
  Widget build(BuildContext context) {
    final sorted = stateCounts.entries.toList()
      ..sort((a, b) {
        final cmp = b.value.compareTo(a.value);
        return cmp != 0 ? cmp : a.key.compareTo(b.key);
      });

    return LayoutBuilder(builder: (context, constraints) {
      final isSmall = constraints.maxWidth < 160;
      final titleFontSize = isSmall ? 11.0 : 13.0;
      final iconSize = isSmall ? 18.0 : 22.0;
      final badgeFontSize = isSmall ? 9.0 : 11.0;

      return Container(
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: strong.withOpacity(0.08), width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(isSmall ? 8 : 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    width: isSmall ? 32 : 40,
                    height: isSmall ? 32 : 40,
                    decoration: BoxDecoration(
                      color: iconBg.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(isSmall ? 8 : 12),
                    ),
                    child: Icon(icon, color: iconBg, size: iconSize),
                  ),
                  SizedBox(width: isSmall ? 6 : 10),
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        color: strong,
                        fontSize: titleFontSize,
                        fontWeight: FontWeight.w800,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: isSmall ? 6 : 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: iconBg.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${sorted.length}',
                      style: TextStyle(
                        color: iconBg,
                        fontSize: badgeFontSize,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: isSmall ? 8 : 12),
              sorted.isEmpty
                  ? Text('No data…',
                      style:
                          TextStyle(color: subtle, fontSize: isSmall ? 10 : 12))
                  : SizedBox(
                      height: isSmall ? 60 : 72,
                      child: SingleChildScrollView(
                        child: Wrap(
                          spacing: isSmall ? 4 : 8,
                          runSpacing: isSmall ? 4 : 8,
                          children: sorted.map((entry) {
                            return Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: isSmall ? 6 : 10,
                                  vertical: isSmall ? 4 : 6),
                              decoration: BoxDecoration(
                                color: iconBg.withOpacity(0.06),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: iconBg.withOpacity(0.2), width: 1),
                              ),
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '${entry.key} ',
                                      style: TextStyle(
                                        color: subtle,
                                        fontSize: isSmall ? 9 : 11,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    TextSpan(
                                      text: '${entry.value}',
                                      style: TextStyle(
                                        color: iconBg,
                                        fontSize: isSmall ? 10 : 12,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
            ],
          ),
        ),
      );
    });
  }
}
