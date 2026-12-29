import 'package:flutter/material.dart';
import '../models/ui_models.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

class TopicTag extends StatelessWidget {
  final MarketTopic topic;
  final String regionLabel;

  const TopicTag({
    super.key,
    required this.topic,
    required this.regionLabel,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = context.isDarkMode;

    late final Color fg;
    late final Color bg;
    late final String topicName;

    switch (topic) {
      case MarketTopic.rain:
        fg = c.topicRain;
        bg = isDark ? const Color(0xFF0C2D48) : const Color(0xFFE0F2FE);
        topicName = 'Mưa';
      case MarketTopic.temp:
        fg = c.topicTemp;
        bg = isDark ? const Color(0xFF3B1F14) : const Color(0xFFFFEDD5);
        topicName = 'Nhiệt độ';
      case MarketTopic.aqi:
        fg = c.topicAqi;
        bg = isDark ? const Color(0xFF2B1B4D) : const Color(0xFFEDE9FE);
        topicName = 'PM2.5';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        '$topicName · $regionLabel',
        style: AppTypography.labelBadge(fg),
      ),
    );
  }
}
