// lib/models/temperature_prediction.dart

class TemperatureProjection {
  final int inMinutes;
  final double predictedTempC;

  TemperatureProjection({
    required this.inMinutes,
    required this.predictedTempC,
  });

  factory TemperatureProjection.fromJson(Map<String, dynamic> json) {
    return TemperatureProjection(
      inMinutes: (json['inMinutes'] as num).toInt(),
      predictedTempC: (json['predictedTempC'] as num).toDouble(),
    );
  }
}

class TemperaturePrediction {
  final String status; // "collecting" | "ready" | "reached"
  final int targetTempC;
  final int elapsedMinutes;
  final int? minutesUntilReady;
  final int? predictedTotalMinutes;
  final int? remainingMinutes;
  final int? toleranceMinutes;
  final int? reachedAtMinute;
  final double? currentTempC;
  final List<TemperatureProjection> projections;

  TemperaturePrediction({
    required this.status,
    required this.targetTempC,
    required this.elapsedMinutes,
    this.minutesUntilReady,
    this.predictedTotalMinutes,
    this.remainingMinutes,
    this.toleranceMinutes,
    this.reachedAtMinute,
    this.currentTempC,
    this.projections = const [],
  });

  factory TemperaturePrediction.fromJson(Map<String, dynamic> json) {
    final rawProjections = json['projections'] as List<dynamic>? ?? [];
    return TemperaturePrediction(
      status: json['status'] as String? ?? 'collecting',
      targetTempC: (json['targetTempC'] as num?)?.toInt() ?? 150,
      elapsedMinutes: (json['elapsedMinutes'] as num?)?.toInt() ?? 0,
      minutesUntilReady: (json['minutesUntilReady'] as num?)?.toInt(),
      predictedTotalMinutes: (json['predictedTotalMinutes'] as num?)?.toInt(),
      remainingMinutes: (json['remainingMinutes'] as num?)?.toInt(),
      toleranceMinutes: (json['toleranceMinutes'] as num?)?.toInt(),
      reachedAtMinute: (json['reachedAtMinute'] as num?)?.toInt(),
      currentTempC: (json['currentTempC'] as num?)?.toDouble(),
      projections: rawProjections
          .map((e) => TemperatureProjection.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
