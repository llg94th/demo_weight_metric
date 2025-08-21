import '../entities/weight_measurement.dart';
import '../entities/scale_range.dart';

class WeightState {
  final WeightMeasurement currentWeight;
  final ScaleRange scaleRange;
  final bool isLoading;
  final String? error;

  const WeightState({
    required this.currentWeight,
    required this.scaleRange,
    this.isLoading = false,
    this.error,
  });

  WeightState copyWith({
    WeightMeasurement? currentWeight,
    ScaleRange? scaleRange,
    bool? isLoading,
    String? error,
  }) {
    return WeightState(
      currentWeight: currentWeight ?? this.currentWeight,
      scaleRange: scaleRange ?? this.scaleRange,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  factory WeightState.initial() {
    return WeightState(
      currentWeight: WeightMeasurement(
        value: 5.0,
        unit: 'kg',
        timestamp: DateTime.now(),
      ),
      scaleRange: ScaleRange(
        minValue: 0.0,
        maxValue: 10.0,
        currentValue: 5.0,
        step: 0.1,
      ),
    );
  }
}
