import 'package:flutter/material.dart';
import '../../domain/entities/scale_range.dart';
import '../../domain/entities/weight_measurement.dart';
import '../../domain/models/weight_state.dart';
import '../widgets/semicircular_scale.dart';
import '../widgets/weight_info_card.dart';

class WeightScalePage extends StatefulWidget {
  const WeightScalePage({super.key});

  @override
  State<WeightScalePage> createState() => _WeightScalePageState();
}

class _WeightScalePageState extends State<WeightScalePage> {
  late WeightState _state;
  late ScaleRange _scaleRange;

  @override
  void initState() {
    super.initState();
    _state = WeightState.initial();
    _scaleRange = _state.scaleRange;
  }

  void _updateValue(double newValue) {
    setState(() {
      _scaleRange = _scaleRange.copyWith(currentValue: newValue);
      _state = _state.copyWith(
        currentWeight: _state.currentWeight.copyWith(value: newValue),
        scaleRange: _scaleRange,
      );
    });
  }

  void _incrementValue() {
    final newValue = (_scaleRange.currentValue + _scaleRange.step)
        .clamp(_scaleRange.minValue, _scaleRange.maxValue);
    _updateValue(newValue);
  }

  void _decrementValue() {
    final newValue = (_scaleRange.currentValue - _scaleRange.step)
        .clamp(_scaleRange.minValue, _scaleRange.maxValue);
    _updateValue(newValue);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Thước Đo Trọng Lượng',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue[600],
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Phần hiển thị thước đo
            Expanded(
              flex: 3,
              child: Container(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Thông tin chi tiết
                    WeightInfoCard(
                      measurement: _state.currentWeight,
                      onTap: () {
                        // Có thể mở dialog hoặc navigate đến trang chi tiết
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Xem chi tiết phép đo'),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                    
                    // Thước đo hình bán nguyệt
                    Expanded(
                      child: Center(
                        child: SemicircularScale(
                          scaleRange: _scaleRange,
                          size: MediaQuery.of(context).size.width * 0.8,
                          primaryColor: Colors.blue[600]!,
                          secondaryColor: Colors.grey[400]!,
                          backgroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Phần controls
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Hiển thị giá trị hiện tại
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 15,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.blue[200]!),
                      ),
                      child: Text(
                        '${_state.currentWeight.displayValue}',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[700],
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 30),
                    
                    // Controls để thay đổi giá trị
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Nút giảm
                        _buildControlButton(
                          icon: Icons.remove,
                          onPressed: _decrementValue,
                          color: Colors.red[400]!,
                        ),
                        
                        // Slider
                        Expanded(
                          child: Slider(
                            value: _scaleRange.currentValue,
                            min: _scaleRange.minValue,
                            max: _scaleRange.maxValue,
                            divisions: ((_scaleRange.maxValue - _scaleRange.minValue) / 
                                       _scaleRange.step).round(),
                            activeColor: Colors.blue[600],
                            inactiveColor: Colors.grey[300],
                            onChanged: _updateValue,
                          ),
                        ),
                        
                        // Nút tăng
                        _buildControlButton(
                          icon: Icons.add,
                          onPressed: _incrementValue,
                          color: Colors.green[400]!,
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 20),
                    
                    // Thông tin phạm vi
                    Text(
                      'Phạm vi: ${_scaleRange.minValue} - ${_scaleRange.maxValue} kg',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onPressed,
    required Color color,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white),
        onPressed: onPressed,
        iconSize: 30,
        padding: const EdgeInsets.all(15),
      ),
    );
  }
}
