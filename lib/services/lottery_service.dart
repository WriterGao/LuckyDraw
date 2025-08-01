import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:lucky_draw/models/lottery_card.dart';
import 'package:lucky_draw/models/lottery_settings.dart';
import 'package:lucky_draw/services/settings_service.dart';

class LotteryService extends ChangeNotifier {
  List<LotteryCard> _cards = [];
  Set<int> _usedNumbers = {};
  int _flipCount = 0;
  final Random _random = Random();

  List<LotteryCard> get cards => _cards;
  bool get isGameComplete => _flipCount == 5;
  int get flipCount => _flipCount;

  LotteryService() {
    _initializeCards();
  }

  void _initializeCards() {
    _cards = List.generate(
      5,
      (index) => LotteryCard(id: index),
    );
    _usedNumbers.clear();
    _flipCount = 0;
  }

  // 翻牌
  Future<void> flipCard(int cardId, SettingsService settingsService) async {
    if (_cards[cardId].isFlipped || _cards[cardId].isAnimating) return;

    // 开始动画
    _cards[cardId] = _cards[cardId].copyWith(isAnimating: true);
    notifyListeners();

    // 模拟翻牌动画时间
    await Future.delayed(const Duration(milliseconds: 300));

    // 生成数字
    int number = _generateNumber(settingsService.settings);
    _usedNumbers.add(number);
    _flipCount++;

    // 完成翻牌
    _cards[cardId] = _cards[cardId].copyWith(
      number: number,
      isFlipped: true,
      isAnimating: false,
    );

    notifyListeners();
  }

  // 根据概率设置生成数字
  int _generateNumber(LotterySettings settings) {
    // 获取当前翻牌位置（第几次翻牌）
    int currentPosition = _flipCount + 1;
    
    // 获取可用的数字（未使用的数字）
    List<int> availableNumbers = [1, 2, 3, 4, 5]
        .where((num) => !_usedNumbers.contains(num))
        .toList();

    if (availableNumbers.length == 1) {
      return availableNumbers.first;
    }

    // 根据概率设置计算权重
    Map<int, int> weights = {};
    int totalWeight = 0;

    for (int number in availableNumbers) {
      int probability = settings.getProbability(currentPosition, number);
      if (probability > 0) {
        weights[number] = probability;
        totalWeight += probability;
      }
    }

    // 如果所有可用数字的概率都是0，则随机选择
    if (totalWeight == 0) {
      return availableNumbers[_random.nextInt(availableNumbers.length)];
    }

    // 根据权重随机选择
    int randomValue = _random.nextInt(totalWeight);
    int currentWeight = 0;

    for (int number in weights.keys) {
      currentWeight += weights[number]!;
      if (randomValue < currentWeight) {
        return number;
      }
    }

    // 兜底：返回第一个可用数字
    return availableNumbers.first;
  }

  // 重置游戏
  void resetGame() {
    _initializeCards();
    notifyListeners();
  }
}