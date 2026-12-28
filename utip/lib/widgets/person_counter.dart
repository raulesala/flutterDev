import 'package:material_ui/material_ui.dart';

class PersonCounter extends StatelessWidget {
  const PersonCounter({
    super.key,
    required this.style,
    required this.theme,
    required this._personCount, required this.onIncrement, required this.onDecrement,
  });

  final TextStyle? style;
  final ThemeData theme;
  final int _personCount;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Split', style: style?.copyWith(color: Colors.black54)),
        Row(
          children: [
            IconButton(
              icon: Icon(Icons.remove, color:theme.colorScheme.primary),
              onPressed: onDecrement,
            ),
            Text('$_personCount', style: style?.copyWith(color: const Color.fromARGB(205, 0, 0, 0))),
            IconButton(
              icon: Icon(Icons.add, color: theme.colorScheme.primary),
              onPressed: onIncrement,
            ),
          ],
        ),
      ],
    );
  }
}