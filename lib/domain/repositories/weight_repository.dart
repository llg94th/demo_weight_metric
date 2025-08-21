import '../entities/weight_measurement.dart';
import '../entities/scale_range.dart';

abstract class WeightRepository {
  Future<WeightMeasurement> getCurrentWeight();
  Future<void> saveWeight(WeightMeasurement weight);
  Future<List<WeightMeasurement>> getWeightHistory();
  Future<ScaleRange> getScaleRange();
  Future<void> updateScaleRange(ScaleRange range);
}
