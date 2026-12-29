import '../models/ui_models.dart';

class MockUiData {
  MockUiData._();

  static const int currentBalance = 1250;
  static const String currentRegion = 'Quận 1, TP.HCM';
  static const String currentUserName = 'Minh Trần';
  static const String currentUserEmail = 'tan@email.com';

  static const List<MarketItem> markets = [
    MarketItem(
      id: 'mkt-q1-rain',
      topic: MarketTopic.rain,
      regionShort: 'Q1',
      regionFull: 'Quận 1, TP.HCM',
      status: MarketStatus.open,
      countdownOrTime: 'Khóa sau 02:14:35',
      question:
          'Từ 14:00 đến 18:00 hôm nay tại Quận 1, tổng lượng mưa tích lũy có vượt 1,0 mm?',
      stationInfo: 'Trạm đối soát: TP.HCM · Quận 1 (Open-Meteo · GMT+7)',
      optionALabel: 'Có mưa',
      optionAOdds: 1.8,
      optionBLabel: 'Không mưa',
      optionBOdds: 2.1,
      thresholdValue: 1.0,
      thresholdUnit: 'mm',
      timeframe: '14:00 – 18:00 (GMT+7)',
      dataSource: 'Open-Meteo Observation · Cập nhật 13:00 GMT+7',
      recentBars: [
        BarPoint(label: 'T2', value: 0.3),
        BarPoint(label: 'T3', value: 2.4),
        BarPoint(label: 'T4', value: 0.2),
        BarPoint(label: 'T5', value: 2.8),
        BarPoint(label: 'T6', value: 0.6),
      ],
      researchNote:
          'Gió mùa Tây Nam duy trì ẩm cao buổi chiều; 2/5 ngày gần nhất ghi nhận mưa rào > 2,0 mm trong khung 14:00–18:00.',
    ),
    MarketItem(
      id: 'mkt-td-temp',
      topic: MarketTopic.temp,
      regionShort: 'Thủ Đức',
      regionFull: 'TP. Thủ Đức, TP.HCM',
      status: MarketStatus.open,
      countdownOrTime: 'Khóa sau 05:40:12',
      question:
          'Nhiệt độ cao nhất hôm nay tại Thủ Đức có vượt 34,5°C không?',
      stationInfo: 'Trạm: TP.HCM · Thủ Đức (Open-Meteo · GMT+7)',
      optionALabel: 'Trên 34,5°C',
      optionAOdds: 2.3,
      optionBLabel: '≤ 34,5°C',
      optionBOdds: 1.6,
      thresholdValue: 34.5,
      thresholdUnit: '°C',
      timeframe: '11:00 – 16:00 (GMT+7)',
      dataSource: 'Open-Meteo Observation · Cập nhật 10:30 GMT+7',
      recentBars: [
        BarPoint(label: 'T2', value: 33.8),
        BarPoint(label: 'T3', value: 34.9),
        BarPoint(label: 'T4', value: 34.1),
        BarPoint(label: 'T5', value: 35.2),
        BarPoint(label: 'T6', value: 33.6),
      ],
      researchNote:
          'Mây tầng trung che phủ nhẹ từ trưa; biên độ nhiệt cao nhất 5 ngày qua dao động quanh ngưỡng 33,6°C – 35,2°C.',
    ),
    MarketItem(
      id: 'mkt-tb-aqi',
      topic: MarketTopic.aqi,
      regionShort: 'Tân Bình',
      regionFull: 'Quận Tân Bình, TP.HCM',
      status: MarketStatus.locked,
      countdownOrTime: 'Chốt lúc 20:00',
      question:
          'PM2.5 trung bình 24h trạm TB-01 hôm nay có cao hơn hôm qua (28,5 µg/m³)?',
      stationInfo: 'Trạm cố định: TB-01 · Đã ngừng nhận dự đoán',
      optionALabel: 'Cao hơn',
      optionAOdds: 1.9,
      optionBLabel: 'Thấp / Bằng',
      optionBOdds: 1.9,
      thresholdValue: 28.5,
      thresholdUnit: 'µg/m³',
      timeframe: '00:00 – 20:00 (GMT+7)',
      dataSource: 'Open-Meteo Air Quality · Trạm TB-01',
      recentBars: [
        BarPoint(label: 'T2', value: 24.0),
        BarPoint(label: 'T3', value: 31.2),
        BarPoint(label: 'T4', value: 29.8),
        BarPoint(label: 'T5', value: 26.4),
        BarPoint(label: 'T6', value: 28.5),
      ],
      researchNote:
          'Mưa chiều hôm qua giúp rửa trôi bụi mịn; lưu lượng giao thông cửa ngõ sân bay tăng nhẹ vào khung chiều tối.',
    ),
  ];

  static const List<PredictionItem> myPredictions = [
    PredictionItem(
      id: 'pred-1',
      marketId: 'mkt-q1-rain',
      topic: MarketTopic.rain,
      region: 'Quận 1',
      questionSummary:
          'Tổng lượng mưa Q1 (14:00–18:00) hôm nay có vượt 1,0 mm?',
      selectedOption: 'Có mưa (> 1,0 mm)',
      pointsStaked: 100,
      lockedOdds: 1.8,
      status: MarketStatus.open,
      personalNote:
          'Mây đối lưu dâng nhanh từ hướng Tây Nam lúc 13:00, độ ẩm cao.',
    ),
    PredictionItem(
      id: 'pred-2',
      marketId: 'mkt-td-temp',
      topic: MarketTopic.temp,
      region: 'Thủ Đức',
      questionSummary:
          'Nhiệt độ cao nhất hôm nay tại Thủ Đức có vượt 34,5°C không?',
      selectedOption: 'Trên 34,5°C',
      pointsStaked: 50,
      lockedOdds: 2.3,
      status: MarketStatus.locked,
    ),
    PredictionItem(
      id: 'pred-3',
      marketId: 'mkt-tb-aqi',
      topic: MarketTopic.aqi,
      region: 'Tân Bình',
      questionSummary:
          'PM2.5 trung bình 24h trạm TB-01 hôm nay có cao hơn hôm qua?',
      selectedOption: 'Cao hơn',
      pointsStaked: 100,
      lockedOdds: 1.9,
      status: MarketStatus.resolving,
    ),
    PredictionItem(
      id: 'pred-4',
      marketId: 'mkt-q1-rain',
      topic: MarketTopic.rain,
      region: 'Quận 1',
      questionSummary:
          'Từ 14:00 đến 18:00 hôm qua tại Quận 1, tổng lượng mưa có vượt 1,0 mm?',
      selectedOption: 'Có mưa (> 1,0 mm)',
      pointsStaked: 100,
      lockedOdds: 1.8,
      status: MarketStatus.settled,
      outcome: SettlementOutcome.win,
      personalNote:
          'Mây đối lưu dâng nhanh từ hướng Tây Nam lúc 13:00, độ ẩm cao.',
    ),
    PredictionItem(
      id: 'pred-5',
      marketId: 'mkt-td-temp',
      topic: MarketTopic.temp,
      region: 'Thủ Đức',
      questionSummary:
          'Nhiệt độ đỉnh trưa qua tại Thủ Đức có vượt ngưỡng 35,0°C?',
      selectedOption: 'Trên 35,0°C',
      pointsStaked: 80,
      lockedOdds: 2.1,
      status: MarketStatus.settled,
      outcome: SettlementOutcome.lose,
    ),
    PredictionItem(
      id: 'pred-6',
      marketId: 'mkt-tb-aqi',
      topic: MarketTopic.aqi,
      region: 'Bình Thạnh',
      questionSummary:
          'Chỉ số PM2.5 trạm BT-02 khung 06:00–12:00 có vượt 30 µg/m³?',
      selectedOption: 'Vượt 30 µg/m³',
      pointsStaked: 100,
      lockedOdds: 1.85,
      status: MarketStatus.voided,
      outcome: SettlementOutcome.voided,
    ),
  ];

  static const List<LedgerEntry> ledgerEntries = [
    LedgerEntry(
      id: 'led-1',
      title: 'Thắng phiên mưa Quận 1',
      subtitle: 'Tất toán SETTLED · 1.8× · 18:20',
      deltaPoints: 180,
    ),
    LedgerEntry(
      id: 'led-2',
      title: 'Đặt phiên nhiệt độ Thủ Đức',
      subtitle: 'Khóa tỷ lệ 2.3× · 13:10',
      deltaPoints: -100,
    ),
    LedgerEntry(
      id: 'led-3',
      title: 'Thưởng xem quảng cáo',
      subtitle: 'Xác thực server · lượt 1/3 · 09:40',
      deltaPoints: 50,
    ),
    LedgerEntry(
      id: 'led-4',
      title: 'Hoàn điểm phiên bị hủy',
      subtitle: 'Trạng thái VOID · thiếu dữ liệu · Hôm qua',
      deltaPoints: 100,
    ),
    LedgerEntry(
      id: 'led-5',
      title: 'Điểm khởi tạo tài khoản',
      subtitle: 'Cấp một lần khi đăng ký · 18/12',
      deltaPoints: 1000,
    ),
  ];

  static const List<NotificationItem> notifications = [
    NotificationItem(
      id: 'noti-1',
      title: 'Mở phiên mới 06:00',
      body: '3 phiên mới tại TP.HCM đã sẵn sàng nghiên cứu.',
      timeLabel: '06:00',
      badgeType: MarketStatus.open,
      unread: true,
    ),
    NotificationItem(
      id: 'noti-2',
      title: 'Sắp khóa phiên (còn 15p)',
      body: 'Phiên mưa Quận 1 sẽ khóa nhận dự đoán lúc 13:45.',
      timeLabel: '13:30',
      badgeType: MarketStatus.locked,
      unread: true,
    ),
    NotificationItem(
      id: 'noti-3',
      title: 'Kết quả đối soát SETTLED',
      body: 'Bạn thắng +180 điểm ở phiên mưa Quận 1.',
      timeLabel: '18:20',
      badgeType: MarketStatus.settled,
    ),
    NotificationItem(
      id: 'noti-4',
      title: 'Cảnh báo trễ dữ liệu',
      body: 'Phiên PM2.5 TB-01 đang RESOLVING (chờ trạm đo).',
      timeLabel: '20:05',
      badgeType: MarketStatus.resolving,
    ),
    NotificationItem(
      id: 'noti-5',
      title: 'Hoàn điểm VOID',
      body: 'Phiên bị mất tín hiệu đo · đã hoàn +100 điểm.',
      timeLabel: 'Hôm qua',
      badgeType: MarketStatus.voided,
    ),
  ];

  static const List<RegionOption> regions = [
    RegionOption(
      id: 'q1',
      name: 'Quận 1 (Trung tâm)',
      stationDesc: 'Trạm Q1 · Mưa, Nhiệt độ',
    ),
    RegionOption(
      id: 'td',
      name: 'TP. Thủ Đức',
      stationDesc: 'Trạm TD · Mưa, Nhiệt độ',
    ),
    RegionOption(
      id: 'tb',
      name: 'Quận Tân Bình',
      stationDesc: 'Trạm TB-01 · Mưa, PM2.5',
    ),
    RegionOption(
      id: 'bt',
      name: 'Quận Bình Thạnh',
      stationDesc: 'Đang cập nhật pilot',
      active: false,
    ),
    RegionOption(
      id: 'q7',
      name: 'Quận 7',
      stationDesc: 'Đang cập nhật pilot',
      active: false,
    ),
  ];

  static const List<LeaderboardEntry> leaderboard = [
    LeaderboardEntry(
      rank: 1,
      displayName: 'An N.',
      sessionsCount: 28,
      accuracyPercent: 84,
    ),
    LeaderboardEntry(
      rank: 2,
      displayName: 'Minh K.',
      sessionsCount: 24,
      accuracyPercent: 79,
    ),
    LeaderboardEntry(
      rank: 3,
      displayName: 'Hà T.',
      sessionsCount: 19,
      accuracyPercent: 76,
    ),
    LeaderboardEntry(
      rank: 4,
      displayName: 'Bảo L.',
      sessionsCount: 18,
      accuracyPercent: 72,
    ),
    LeaderboardEntry(
      rank: 5,
      displayName: 'Trang P.',
      sessionsCount: 15,
      accuracyPercent: 70,
    ),
    LeaderboardEntry(
      rank: 6,
      displayName: 'Duy H.',
      sessionsCount: 12,
      accuracyPercent: 69,
    ),
    LeaderboardEntry(
      rank: 7,
      displayName: 'Khoa M.',
      sessionsCount: 10,
      accuracyPercent: 68,
    ),
    LeaderboardEntry(
      rank: 14,
      displayName: 'Bạn (Minh Trần)',
      sessionsCount: 22,
      accuracyPercent: 68,
      isCurrentUser: true,
    ),
  ];
}
