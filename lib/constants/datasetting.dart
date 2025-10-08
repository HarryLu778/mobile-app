import 'package:aad_oauth/model/config.dart';

class DataSetting {
  DataSetting._();

  static final DataSetting _instance = DataSetting._();

  static DataSetting get instance => _instance;
  static String accessToken = '';
  static String officeLocation = '';
  static Config? config;

  static List<Map<String, dynamic>> betAmounts = [
    {"label": "5", 'total': 5.0},
    {"label": "25", 'total': 25.0},
    {"label": "50", 'total': 50.0},
    {"label": "100", 'total': 100.0},
    {"label": "500", 'total': 500.0},
    {"label": "1000", 'total': 1000.0},
    {"label": "5k", 'total': 5000.0},
    {"label": "10k", 'total': 10000.0},
    {"label": "50k", 'total': 50000.0},
    {"label": "100k", 'total': 100000.0},
  ];

  static List<Map<String, dynamic>> volBets = [
    {"label": "1", 'total': 1.0},
    {"label": "1.5", 'total': 1.5},
    {"label": "2", 'total': 2.0},
    {"label": "3", 'total': 3.0},
    {"label": "4", 'total': 4.0},
    {"label": "4.5", 'total': 4.5},
    {"label": "7", 'total': 7.0},
    {"label": "8", 'total': 8.0},
    {"label": "9", 'total': 9.0},
    {"label": "10", 'total': 10.0}
  ];

  static List<Map<String, dynamic>> volPlayerVol = [
    {"label": "0", 'total': 0.0},
    {"label": "1", 'total': 1.0},
    {"label": "2", 'total': 2.0},
    {"label": "3", 'total': 3.0},
    {"label": "4", 'total': 4.0},
    {"label": "5", 'total': 5.0},
    {"label": "6", 'total': 6.0},
    {"label": "7", 'total': 7.0},
    {"label": "8", 'total': 8.0},
    {"label": "9", 'total': 9.0},
  ];
}
