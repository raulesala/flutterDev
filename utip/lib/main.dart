import 'package:material_ui/material_ui.dart';
import 'package:utip/widgets/bill_amount_field.dart';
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
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF673AB7)),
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
  double _billTotal = 0.0;

  double totalPerPerson() {
    double totalTip = _billTotal * _tipPercentage;
    double totalAmount = _billTotal + totalTip;
    return totalAmount / _personCount;
  }

  double totalTip() {
    return _billTotal * _tipPercentage;
  } 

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
    double total = totalPerPerson();
    double totalT = totalTip();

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
                  Text(total.toStringAsFixed(2),style: style?.copyWith(color: Colors.black54, 
                    fontSize: theme.textTheme.displaySmall!.fontSize,
                    ),
                  ),
                ],
              )),
          ),
          // Form
          Padding(
            padding: const EdgeInsets.all(8),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFFFF),
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: Colors.black54),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: BillAmountField(style: style,
                      billAmount: _billTotal.toString(),
                      onChanged: (value) {
                        setState(() {
                          _billTotal = double.tryParse(value) ?? 0.0;
                        });
                      },
                    ),
                  ),
              
                  PersonCounter(style: style, theme: theme, personCount: _personCount, onIncrement: increment, onDecrement: decrement),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Tip', style: style?.copyWith(color: Colors.black54)),
                      Text(totalT.toStringAsFixed(2), style: style?.copyWith(color: Colors.black54)),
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