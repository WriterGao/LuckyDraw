import 'package:equatable/equatable.dart';

class LotterySettings extends Equatable {
  // 每个位置(第几次翻牌)对应每个数字(1-5)的概率
  final Map<int, Map<int, int>> probabilitySettings;

  const LotterySettings({
    required this.probabilitySettings,
  });

  // 默认设置：所有位置所有数字都是20%概率
  factory LotterySettings.defaultSettings() {
    Map<int, Map<int, int>> defaultProbs = {};
    for (int position = 1; position <= 5; position++) {
      defaultProbs[position] = {};
      for (int number = 1; number <= 5; number++) {
        defaultProbs[position]![number] = 20;
      }
    }
    return LotterySettings(probabilitySettings: defaultProbs);
  }

  // 获取指定位置指定数字的概率
  int getProbability(int position, int number) {
    return probabilitySettings[position]?[number] ?? 0;
  }

  // 设置指定位置指定数字的概率
  LotterySettings setProbability(int position, int number, int probability) {
    Map<int, Map<int, int>> newSettings = Map.from(probabilitySettings);
    newSettings[position] ??= {};
    newSettings[position]![number] = probability.clamp(0, 100);
    return LotterySettings(probabilitySettings: newSettings);
  }

  // 转换为JSON
  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    probabilitySettings.forEach((position, numberProbs) {
      json[position.toString()] = numberProbs.map(
        (number, prob) => MapEntry(number.toString(), prob),
      );
    });
    return json;
  }

  // 从JSON创建
  factory LotterySettings.fromJson(Map<String, dynamic> json) {
    Map<int, Map<int, int>> settings = {};
    json.forEach((positionStr, numberProbs) {
      int position = int.parse(positionStr);
      settings[position] = {};
      (numberProbs as Map<String, dynamic>).forEach((numberStr, prob) {
        int number = int.parse(numberStr);
        settings[position]![number] = prob as int;
      });
    });
    return LotterySettings(probabilitySettings: settings);
  }

  @override
  List<Object?> get props => [probabilitySettings];
}