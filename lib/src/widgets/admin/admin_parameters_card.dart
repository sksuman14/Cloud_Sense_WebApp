import 'package:flutter/material.dart';

/// Card displaying the supported environmental parameters in the Admin Dashboard.
class AdminParametersCard extends StatelessWidget {
  final Color cardColor;
  final Color strong;
  final Color subtle;

  const AdminParametersCard({
    super.key,
    required this.cardColor,
    required this.strong,
    required this.subtle,
  });

  static const List<Map<String, dynamic>> _parameters = [
    {'label': 'Temperature', 'icon': Icons.thermostat, 'color': Colors.orange},
    {'label': 'Pressure', 'icon': Icons.compress, 'color': Colors.blue},
    {'label': 'Humidity', 'icon': Icons.water_drop, 'color': Colors.cyan},
    {'label': 'Light Intensity', 'icon': Icons.wb_sunny, 'color': Colors.yellow},
    {'label': 'Wind Speed', 'icon': Icons.air, 'color': Colors.teal},
    {'label': 'Wind Direction', 'icon': Icons.explore, 'color': Colors.green},
    {'label': 'Rainfall', 'icon': Icons.grain, 'color': Colors.indigo},
    {
      'label': 'Sunshine Hours',
      'icon': Icons.wb_sunny_outlined,
      'color': Colors.amber
    },
    {'label': 'PAR', 'icon': Icons.lightbulb_outline, 'color': Colors.lime},
    {
      'label': 'UV Radiation',
      'icon': Icons.brightness_high,
      'color': Colors.deepPurple
    },
    {
      'label': 'Solar Radiation',
      'icon': Icons.solar_power,
      'color': Colors.deepOrange
    },
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final isSmall = constraints.maxWidth < 160;
      final titleFontSize = isSmall ? 12.0 : 14.0;
      final iconSize = isSmall ? 20.0 : 26.0;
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
                    width: isSmall ? 36 : 44,
                    height: isSmall ? 36 : 44,
                    decoration: BoxDecoration(
                      color: Colors.purple.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(isSmall ? 8 : 12),
                    ),
                    child: Icon(Icons.analytics_outlined,
                        color: Colors.purple, size: iconSize),
                  ),
                  SizedBox(width: isSmall ? 8 : 12),
                  Expanded(
                    child: Text(
                      'Parameters',
                      style: TextStyle(
                        color: strong,
                        fontSize: titleFontSize,
                        fontWeight: FontWeight.w800,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: isSmall ? 4 : 8),
                  Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: isSmall ? 6 : 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.purple.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${_parameters.length}',
                      style: TextStyle(
                        color: Colors.purple,
                        fontSize: badgeFontSize,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: isSmall ? 8 : 12),
              SizedBox(
                height: isSmall ? 60 : 80,
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: isSmall ? 4 : 8,
                    runSpacing: isSmall ? 4 : 8,
                    children: _parameters.map((param) {
                      final color = param['color'] as Color;
                      return Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: isSmall ? 6 : 10,
                            vertical: isSmall ? 4 : 6),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: color.withOpacity(0.2), width: 1),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(param['icon'] as IconData,
                                color: color, size: isSmall ? 10 : 14),
                            SizedBox(width: isSmall ? 3 : 5),
                            Text(
                              param['label'] as String,
                              style: TextStyle(
                                color: strong,
                                fontSize: isSmall ? 8 : 10,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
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
