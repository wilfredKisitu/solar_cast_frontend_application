import 'package:flutter/material.dart';
import 'package:solarcast_frontend/Themes/colors.dart';
import 'package:solarcast_frontend/Themes/text_style.dart';

class NotificationCard extends StatelessWidget {
  final String prefixIcon;
  final String title;
  final int count;
  final String unit;
  final VoidCallback onTap;

  const NotificationCard({
    super.key,
    required this.prefixIcon,
    required this.title,
    required this.count,
    required this.unit,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColor.primaryWhite,
      elevation: 0,
      child: ListTile(
        leading: Image.asset(prefixIcon), // Prefix Icon
        title: Text(title, style: AppTextStyles.normal3),
        subtitle: Row(
          crossAxisAlignment: CrossAxisAlignment.end, // Align unit at bottom
          children: [
            Text(
              '$count', // Large count
              style: AppTextStyles.heading4,
            ),
            const SizedBox(width: 4),
            Text(
              unit, // Smaller unit
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.chevron_right, size: 30),
          onPressed: onTap,
        ),
      ),
    );
  }
}
