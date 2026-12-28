import 'package:material_ui/material_ui.dart';
import 'package:utip/widgets/person_counter.dart';
import 'package:utip/widgets/tip_slider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UTip App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Utip(),
    );
  }
}

class Utip extends StatefulWidget {
  const new({super.key});

  @override
  State<Utip> createState() => _UtipState();
}

class _UtipState extends State<Utip> {
  int _personCount = 1;

  double _tipPercentage = 0.0;

  // Methods
  void increment() {
    setState(() {
      _personCount++;
    });
  }

  void decrement() {
    if (_personCount > 1) {
      setState(() {
        _personCount--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    // Add Style
    final style = theme.textTheme.titleMedium?.copyWith(
      color: theme.colorScheme.onPrimary,
      fontWeight: FontWeight.bold,
    );
    return Scaffold(
      appBar: AppBar(title: const Text('UTip'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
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
                  Text('\$33.89', style: style?.copyWith(color: Colors.black54, 
                    fontSize: theme.textTheme.displaySmall!.fontSize,
                    ),
                  ),
                ],
              )),
          ),
          // Form
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: theme.colorScheme.primary),
              ),
              child: Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Amount',
                      hintStyle: style?.copyWith(color: Colors.black54),
                      prefixIcon: const Icon(Icons.attach_money, color: Colors.black54),
                      labelText: 'Bill Amount',
                    ),
                    keyboardType: TextInputType.number,
                    keyboardAppearance: Brightness.dark,
                    onChanged: (String value) {
                      print(value); // Handle bill amount change
                    },
                  ),
                  PersonCounter(style: style, theme: theme, personCount: _personCount, onIncrement: increment, onDecrement: decrement),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Tip', style: style?.copyWith(color: Colors.black54)),
                      Text('\$5.00', style: style?.copyWith(color: Colors.black54)),
                    ],
                  ),
                  Text('${(_tipPercentage * 100).round()}%', style: style?.copyWith(color: Colors.black54)),

                  const SizedBox(height: 20),
                      TipSlider(tipPercentage: _tipPercentage,
                      onChanged: (double value) {
                        setState(() {
                        _tipPercentage = value;
                        });
                        }),
                ],
              ),
            ),
          ),
        ],
      ),
  );
  }
}