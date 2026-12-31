import 'package:material_ui/material_ui.dart';

class TotalPerPerson extends StatelessWidget {
  const new({
    super.key,
    required this.theme,
    required this.style,
    required this.total,
  });

  final ThemeData theme;
  final TextStyle? style;
  final double total;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: theme.colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: theme.colorScheme.primary),
        ),
        child: Column(
          children: [
            Text('Total per Person', style: style?.copyWith(color: Colors.black54)),
            Text(total.toStringAsFixed(2),style: style?.copyWith(color: Colors.black54, 
              fontSize: theme.textTheme.displaySmall!.fontSize,
              ),
            ),
          ],
        )),
    );
  }
}