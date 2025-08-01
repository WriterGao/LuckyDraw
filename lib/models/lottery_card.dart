import 'package:equatable/equatable.dart';

class LotteryCard extends Equatable {
  final int id;
  final int? number;
  final bool isFlipped;
  final bool isAnimating;

  const LotteryCard({
    required this.id,
    this.number,
    this.isFlipped = false,
    this.isAnimating = false,
  });

  LotteryCard copyWith({
    int? id,
    int? number,
    bool? isFlipped,
    bool? isAnimating,
  }) {
    return LotteryCard(
      id: id ?? this.id,
      number: number ?? this.number,
      isFlipped: isFlipped ?? this.isFlipped,
      isAnimating: isAnimating ?? this.isAnimating,
    );
  }

  @override
  List<Object?> get props => [id, number, isFlipped, isAnimating];
}