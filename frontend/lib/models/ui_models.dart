enum MarketStatus {
  open,
  locked,
  resolving,
  settled,
  voided,
  draft,
}

enum MarketTopic {
  rain,
  temp,
  aqi,
}

enum SettlementOutcome {
  win,
  lose,
  voided,
}

class BarPoint {
  final String label;
  final double value;

  const BarPoint({required this.label, required this.value});
}

class MarketItem {
  final String id;
  final MarketTopic topic;
  final String regionShort;
  final String regionFull;
  final MarketStatus status;
  final String countdownOrTime;
  final String question;
  final String stationInfo;
  final String optionALabel;
  final double optionAOdds;
  final String optionBLabel;
  final double optionBOdds;
  final double thresholdValue;
  final String thresholdUnit;
  final String timeframe;
  final String dataSource;
  final List<BarPoint> recentBars;
  final String researchNote;

  const MarketItem({
    required this.id,
    required this.topic,
    required this.regionShort,
    required this.regionFull,
    required this.status,
    required this.countdownOrTime,
    required this.question,
    required this.stationInfo,
    required this.optionALabel,
    required this.optionAOdds,
    required this.optionBLabel,
    required this.optionBOdds,
    required this.thresholdValue,
    required this.thresholdUnit,
    required this.timeframe,
    required this.dataSource,
    required this.recentBars,
    required this.researchNote,
  });

  String get topicName {
    switch (topic) {
      case MarketTopic.rain:
        return 'Mưa';
      case MarketTopic.temp:
        return 'Nhiệt độ';
      case MarketTopic.aqi:
        return 'PM2.5';
    }
  }
}

class PredictionItem {
  final String id;
  final String marketId;
  final MarketTopic topic;
  final String region;
  final String questionSummary;
  final String selectedOption;
  final int pointsStaked;
  final double lockedOdds;
  final MarketStatus status;
  final SettlementOutcome? outcome;
  final String? personalNote;

  const PredictionItem({
    required this.id,
    required this.marketId,
    required this.topic,
    required this.region,
    required this.questionSummary,
    required this.selectedOption,
    required this.pointsStaked,
    required this.lockedOdds,
    required this.status,
    this.outcome,
    this.personalNote,
  });

  int get potentialPayout => (pointsStaked * lockedOdds).round();
  int get netProfit => potentialPayout - pointsStaked;
}

class LedgerEntry {
  final String id;
  final String title;
  final String subtitle;
  final int deltaPoints;

  const LedgerEntry({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.deltaPoints,
  });
}

class NotificationItem {
  final String id;
  final String title;
  final String body;
  final String timeLabel;
  final MarketStatus badgeType;
  final bool unread;

  const NotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.timeLabel,
    required this.badgeType,
    this.unread = false,
  });
}

class RegionOption {
  final String id;
  final String name;
  final String stationDesc;
  final bool active;

  const RegionOption({
    required this.id,
    required this.name,
    required this.stationDesc,
    this.active = true,
  });
}

class LeaderboardEntry {
  final int rank;
  final String displayName;
  final int sessionsCount;
  final int accuracyPercent;
  final bool isCurrentUser;

  const LeaderboardEntry({
    required this.rank,
    required this.displayName,
    required this.sessionsCount,
    required this.accuracyPercent,
    this.isCurrentUser = false,
  });
}
