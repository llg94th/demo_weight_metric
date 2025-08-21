class ScaleRange {
  final double minValue;
  final double maxValue;
  final double currentValue;
  final double step;

  const ScaleRange({
    required this.minValue,
    required this.maxValue,
    required this.currentValue,
    required this.step,
  });

  List<double> get visibleValues {
    final values = <double>[];
    
    // Luôn lấy 5 giá trị xung quanh giá trị hiện tại
    // Giá trị hiện tại ở giữa (index 2)
    for (int i = -2; i <= 2; i++) {
      double value;
      
      if (i == 0) {
        // Giá trị hiện tại - giữ nguyên
        value = currentValue;
      } else {
        // Các giá trị bên cạnh - làm tròn thành số nguyên
        final rawValue = currentValue + (i * step);
        value = rawValue.round().toDouble();
        
        // Đảm bảo giá trị nằm trong phạm vi
        if (value < minValue) {
          value = minValue;
        } else if (value > maxValue) {
          value = maxValue;
        }
      }
      
      values.add(value);
    }
    
    // Loại bỏ các giá trị trùng lặp và sắp xếp
    final uniqueValues = values.toSet().toList();
    uniqueValues.sort();
    
    // Đảm bảo luôn có 5 giá trị
    while (uniqueValues.length < 5) {
      if (uniqueValues.isNotEmpty && uniqueValues.first > minValue) {
        final newValue = uniqueValues.first - 1.0;
        if (newValue >= minValue) {
          uniqueValues.insert(0, newValue);
        }
      } else if (uniqueValues.isNotEmpty && uniqueValues.last < maxValue) {
        final newValue = uniqueValues.last + 1.0;
        if (newValue <= maxValue) {
          uniqueValues.add(newValue);
        }
      } else {
        break;
      }
    }
    
    return uniqueValues;
  }

  double get currentIndex => ((currentValue - minValue) / step).round().toDouble();

  ScaleRange copyWith({
    double? minValue,
    double? maxValue,
    double? currentValue,
    double? step,
  }) {
    return ScaleRange(
      minValue: minValue ?? this.minValue,
      maxValue: maxValue ?? this.maxValue,
      currentValue: currentValue ?? this.currentValue,
      step: step ?? this.step,
    );
  }
}
