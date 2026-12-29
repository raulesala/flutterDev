import 'package:material_ui/material_ui.dart';

class BillAmountField extends StatelessWidget {
  const new({
    super.key,
    required this.style, required this.billAmount, required this.onChanged,
  });

  final TextStyle? style;
  final String billAmount;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: Colors.black54),
        ),
        hintText: 'Amount',
        hintStyle: style?.copyWith(color: Colors.black54),
        prefixIcon: const Icon(Icons.attach_money, color: Colors.black54),
        labelText: 'Bill Amount',
      ),
      keyboardType: TextInputType.number,
      keyboardAppearance: Brightness.dark,
      onChanged: (String value) {
        onChanged(value);
      },
    );
  }
}