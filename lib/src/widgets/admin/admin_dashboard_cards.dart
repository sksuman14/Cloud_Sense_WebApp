import 'package:flutter/material.dart';

/// KPI stat card used in the Admin Dashboard overview grid.
class AdminStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color iconBg;
  final Color cardColor;
  final Color strong;
  final Color subtle;
  final VoidCallback? onTap;
  final bool isSelected;

  const AdminStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.iconBg,
    required this.cardColor,
    required this.strong,
    required this.subtle,
    this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? iconBg.withOpacity(0.12) : cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: isSelected ? iconBg : strong.withOpacity(0.08),
              width: isSelected ? 2 : 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isSelected ? 0.08 : 0.04),
              blurRadius: isSelected ? 12 : 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Column(
            children: [
              Container(height: 3, width: double.infinity, color: iconBg),
              Expanded(
                child: LayoutBuilder(builder: (context, cardConstraints) {
                  final isSmallCard = cardConstraints.maxWidth < 160;
                  return Padding(
                    padding: EdgeInsets.all(isSmallCard ? 8 : 14),
                    child: Row(
                      children: [
                        Container(
                          width: isSmallCard ? 30 : 48,
                          height: isSmallCard ? 30 : 48,
                          decoration: BoxDecoration(
                            color: iconBg.withOpacity(0.12),
                            borderRadius:
                                BorderRadius.circular(isSmallCard ? 8 : 14),
                          ),
                          child: Icon(icon,
                              color: iconBg, size: isSmallCard ? 16 : 28),
                        ),
                        SizedBox(width: isSmallCard ? 6 : 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  value.isNotEmpty ? value : "N/A",
                                  style: TextStyle(
                                    color: strong,
                                    fontSize: isSmallCard ? 14 : 22,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 1),
                              Text(
                                title.isNotEmpty ? title : "Unknown",
                                style: TextStyle(
                                  color: subtle,
                                  fontSize: isSmallCard ? 9 : 13,
                                  fontWeight: FontWeight.w500,
                                ),
                                overflow: TextOverflow.visible,
                                maxLines: 2,
                                softWrap: true,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Container card for major sections (Devices, Users, Alerts, etc.) on the Admin Dashboard.
class AdminSectionCard extends StatelessWidget {
  final String title;
  final Widget child;
  final Color cardColor;
  final Color strong;
  final Color subtle;

  const AdminSectionCard({
    super.key,
    required this.title,
    required this.child,
    required this.cardColor,
    required this.strong,
    required this.subtle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: strong.withOpacity(0.08), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: strong,
                fontSize: 18,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 14),
            child,
          ],
        ),
      ),
    );
  }
}

/// Styled search input used across Admin Dashboard sections.
class AdminSearchField extends StatelessWidget {
  final String hint;
  final void Function(String) onChanged;
  final Color strong;
  final Color subtle;
  final bool isDark;

  const AdminSearchField({
    super.key,
    required this.hint,
    required this.onChanged,
    required this.strong,
    required this.subtle,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      style: TextStyle(color: strong, fontSize: 14),
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.search, color: subtle, size: 20),
        hintText: hint,
        hintStyle: TextStyle(color: subtle, fontSize: 14),
        filled: true,
        fillColor:
            (isDark ? const Color(0xFF1D2B38) : Colors.black.withOpacity(0.03)),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: strong.withOpacity(0.1)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: strong.withOpacity(0.1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF1976D2), width: 1.5),
        ),
      ),
    );
  }
}

/// Glowing circular status indicator dot.
class AdminStatusDot extends StatelessWidget {
  final Color color;

  const AdminStatusDot({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
              color: color.withOpacity(0.35), blurRadius: 8, spreadRadius: 1)
        ],
      ),
    );
  }
}
