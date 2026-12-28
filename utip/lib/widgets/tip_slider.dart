import 'package:material_ui/material_ui.dart';

class TipSlider extends StatelessWidget {
  const new({
    super.key,
    required this._tipPercentage, required this.onChanged,
  });

  final double _tipPercentage;
  final ValueChanged<double>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Slider(
      value: _tipPercentage,
      min: 0.0,
      max: 0.5,
      label: '${(_tipPercentage * 100).round()}%',
      divisions: 10,
      onChanged: onChanged,  
    );
    
  }
}