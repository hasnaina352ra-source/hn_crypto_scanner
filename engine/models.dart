import 'dart:math' as math;

enum Timeframe { m15, h1, h4 }

enum SignalType { strongBuy, dipBuy, none }

extension SignalTypeLabel on SignalType {
  String get label => switch (this) {
        SignalType.strongBuy => 'STRONG BUY (Trend Breakout)',
        SignalType.dipBuy => 'DIP BUY (Support Reversal)',
        SignalType.none => 'NO SIGNAL',
      };
  String get key => switch (this) {
        SignalType.strongBuy => 'A',
        SignalType.dipBuy => 'B',
        SignalType.none => '-',
      };
}

class Candle {
  final DateTime openTime;
  final double open;
  final double high;
  final double low;
  final double close;
  final double volume;
  final double quoteVolume;
  final double takerBuyBase;
  final bool isClosed;

  const Candle({
    required this.openTime,
    required this.open,
    required this.high,
    required this.low,
    required this.close,
    required this.volume,
    this.quoteVolume = 0,
    this.takerBuyBase = 0,
    this.isClosed = true,
  });

  double get range => math.max(high - low, 1e-12);
  double get body => (close - open).abs();
  double get bodyRatio => body / range;
  double get upperWick => high - math.max(open, close);
  double get lowerWick => math.min(open, close) - low;
  bool get isBullish => close > open;
  double get takerBuyShare => volume <= 0 ? 0 : takerBuyBase / volume;

  factory Candle.fromBinance(List<dynamic> k, {bool isClosed = true}) => Candle(
        openTime: DateTime.fromMillisecondsSinceEpoch(k[0] as int, isUtc: true),
        open: double.parse(k[1].toString()),
        high: double.parse(k[2].toString()),
        low: double.parse(k[3].toString()),
        close: double.parse(k[4].toString()),
        volume: double.parse(k[5].toString()),
        quoteVolume: double.parse(k[7].toString()),
        takerBuyBase: double.parse(k[9].toString()),
        isClosed: isClosed,
      );
}

class RuleResult {
  final String id;
  final String label;
  final double earned;
  final double max;
  final bool passed;
  final String detail;

  const RuleResult({
    required this.id,
    required this.label,
    required this.earned,
    required this.max,
    required this.passed,
    required this.detail,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'label': label,
        'earned': earned,
        'max': max,
        'passed': passed,
        'detail': detail,
      };
}

class TradePlan {
  final double entryLow;
  final double entryHigh;
  final double stopLoss;
  final double tp1;
  final double tp2;
  final double tp3;
  final double atr;

  const TradePlan({
    required this.entryLow,
    required this.entryHigh,
    required this.stopLoss,
    required this.tp1,
    required this.tp2,
    required this.tp3,
    required this.atr,
  });

  double get entryMid => (entryLow + entryHigh) / 2;
  double get risk => math.max(entryMid - stopLoss, 1e-12);
  double get rr1 => (tp1 - entryMid) / risk;
  double get rr2 => (tp2 - entryMid) / risk;
  double get rr3 => (tp3 - entryMid) / risk;
  double get stopPct => (entryMid - stopLoss) / entryMid * 100;

  Map<String, dynamic> toJson() => {
        'entryLow': entryLow,
        'entryHigh': entryHigh,
        'stopLoss': stopLoss,
        'tp1': tp1,
        'tp2': tp2,
        'tp3': tp3,
        'atr': atr,
        'rr1': rr1,
        'rr2': rr2,
        'rr3': rr3,
      };
}

enum SuppressReason { none, lowLiquidity, scoreBelowThreshold, cooldown, insufficientData }

class SignalEvaluation {
  final String symbol;
  final DateTime evaluatedAt;
  final double price;
  final double scoreA;
  final double scoreB;
  final List<RuleResult> rulesA;
  final List<RuleResult> rulesB;
  final SignalType type;
  final TradePlan? plan;
  final bool shouldNotify;
  final SuppressReason suppressed;
  final double quoteVolume24h;

  const SignalEvaluation({
    required this.symbol,
    required this.evaluatedAt,
    required this.price,
    required this.scoreA,
    required this.scoreB,
    required this.rulesA,
    required this.rulesB,
    required this.type,
    required this.plan,
    required this.shouldNotify,
    required this.suppressed,
    required this.quoteVolume24h,
  });

  double get bestScore => math.max(scoreA, scoreB);
  int get confidence => bestScore.round().clamp(0, 100);

  Map<String, dynamic> toJson() => {
        'symbol': symbol,
        'evaluatedAt': evaluatedAt.toIso8601String(),
        'price': price,
        'scoreA': scoreA,
        'scoreB': scoreB,
        'type': type.key,
        'confidence': confidence,
        'shouldNotify': shouldNotify,
        'suppressed': suppressed.name,
        'quoteVolume24h': quoteVolume24h,
        'rulesA': rulesA.map((r) => r.toJson()).toList(),
        'rulesB': rulesB.map((r) => r.toJson()).toList(),
        'plan': plan?.toJson(),
      };
}
