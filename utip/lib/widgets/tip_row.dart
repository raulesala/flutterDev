import 'package:material_ui/material_ui.dart';

class TipRow extends StatelessWidget {
  const new({
    super.key,
    required this.style,
    required this.totalT,
  });

  final TextStyle? style;
  final double totalT;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Tip', style: style?.copyWith(color: Colors.black54)),
        Text(totalT.toStringAsFixed(2), style: style?.copyWith(color: Colors.black54)),
      ],
    );
  }
}