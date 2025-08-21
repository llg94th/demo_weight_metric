class WeightMeasurement {
  final double value;
  final String unit;
  final DateTime timestamp;

  const WeightMeasurement({
    required this.value,
    required this.unit,
    required this.timestamp,
  });

  String get displayValue => '${value.toStringAsFixed(1)} $unit';

  WeightMeasurement copyWith({
    double? value,
    String? unit,
    DateTime? timestamp,
  }) {
    return WeightMeasurement(
      value: value ?? this.value,
      unit: unit ?? this.unit,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WeightMeasurement &&
        other.value == value &&
        other.unit == unit &&
        other.timestamp == timestamp;
  }

  @override
  int get hashCode => value.hashCode ^ unit.hashCode ^ timestamp.hashCode;
}
