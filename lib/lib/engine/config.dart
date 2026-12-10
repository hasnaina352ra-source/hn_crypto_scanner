class EngineConfig {
  final double minQuoteVolume24h;
  final double triggerScore;

  final int rsiPeriod;
  final int atrPeriod;
  final int macdFast, macdSlow, macdSignal;
  final int volumeAvgPeriod;

  final double volumeSurgeMult;
  final double rsiMomentumMin, rsiMomentumMax;
  final int breakoutLookback;
  final double minBodyRatio;
  final int macdCrossLookback;
  final int emaSlopeLookback;

  final double supportTolerancePct;
  final double supportIdealPct;
  final double rsiOversold;
  final double rsiRecovery;
  final int rsiRecoveryLookback;
  final double buyVolumeShare;
  final double bounceVolumeMult;

  final double stopAtrMultA, stopAtrMultB;
  final double minStopPct, maxStopPct;
  final double tp1Pct, tp2Pct, tp3Pct;
  final double entryBandPct;
  final double minRr2;

  final Duration cooldown;
  final double cooldownOverridePctMove;

  const EngineConfig({
    this.minQuoteVolume24h = 5000000,
    this.triggerScore = 75,
    this.rsiPeriod = 14,
    this.atrPeriod = 14,
    this.macdFast = 12,
    this.macdSlow = 26,
    this.macdSignal = 9,
    this.volumeAvgPeriod = 20,
    this.volumeSurgeMult = 1.8,
    this.rsiMomentumMin = 55,
    this.rsiMomentumMax = 72,
    this.breakoutLookback = 20,
    this.minBodyRatio = 0.60,
    this.macdCrossLookback = 3,
    this.emaSlopeLookback = 3,
    this.supportTolerancePct = 1.2,
    this.supportIdealPct = 0.5,
    this.rsiOversold = 32,
    this.rsiRecovery = 35,
    this.rsiRecoveryLookback = 6,
    this.buyVolumeShare = 0.55,
    this.bounceVolumeMult = 1.3,
    this.stopAtrMultA = 1.5,
    this.stopAtrMultB = 1.0,
    this.minStopPct = 1.0,
    this.maxStopPct = 6.0,
    this.tp1Pct = 3.0,
    this.tp2Pct = 7.0,
    this.tp3Pct = 12.0,
    this.entryBandPct = 0.25,
    this.minRr2 = 1.5,
    this.cooldown = const Duration(hours: 2),
    this.cooldownOverridePctMove = 4.0,
  });

  int get minM15 => 120;
  int get minH1 => 60;
  int get minH4 => 210;
}
