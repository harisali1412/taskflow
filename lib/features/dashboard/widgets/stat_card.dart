import 'package:flutter/material.dart';

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final IconData icon;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Adaptive sizing
        double iconSize = constraints.maxWidth * 0.15;
        iconSize = iconSize.clamp(24, 48); // min 24, max 48

        double fontSizeTitle = constraints.maxWidth * 0.08;
        fontSizeTitle = fontSizeTitle.clamp(12, 18);

        double fontSizeValue = constraints.maxWidth * 0.15;
        fontSizeValue = fontSizeValue.clamp(16, 28);

        double paddingSize = constraints.maxWidth * 0.08;
        paddingSize = paddingSize.clamp(12, 24);

        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 2,
          child: Padding(
            padding: EdgeInsets.all(paddingSize),
            child: Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: EdgeInsets.all(paddingSize * 0.5),
                  child: Icon(
                    icon,
                    color: color,
                    size: iconSize,
                  ),
                ),
                SizedBox(width: paddingSize),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              fontSize: fontSizeTitle,
                            ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        value,
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: fontSizeValue,
                            ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}