import '../../domain/entities/weight_measurement.dart';
import '../../domain/entities/scale_range.dart';
import '../../domain/repositories/weight_repository.dart';

class WeightRepositoryImpl implements WeightRepository {
  WeightMeasurement? _currentWeight;
  ScaleRange? _scaleRange;

  @override
  Future<WeightMeasurement> getCurrentWeight() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 100));
    
    return _currentWeight ?? WeightMeasurement(
      value: 5.0,
      unit: 'kg',
      timestamp: DateTime.now(),
    );
  }

  @override
  Future<void> saveWeight(WeightMeasurement weight) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 100));
    _currentWeight = weight;
  }

  @override
  Future<List<WeightMeasurement>> getWeightHistory() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 100));
    
    // Return mock data
    return [
      WeightMeasurement(value: 4.5, unit: 'kg', timestamp: DateTime.now()),
      WeightMeasurement(value: 5.0, unit: 'kg', timestamp: DateTime.now()),
      WeightMeasurement(value: 5.2, unit: 'kg', timestamp: DateTime.now()),
    ];
  }

  @override
  Future<ScaleRange> getScaleRange() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 100));
    
    return _scaleRange ?? const ScaleRange(
      minValue: 0.0,
      maxValue: 10.0,
      currentValue: 5.0,
      step: 0.5,
    );
  }

  @override
  Future<void> updateScaleRange(ScaleRange range) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 100));
    _scaleRange = range;
  }
}
