import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const DiceApp());
}

class DiceApp extends StatelessWidget {
  const DiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text('Dice App'),
          centerTitle: true,
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  print('First Dice Clicked');
                },
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Image.asset(
                    'images/dice1.png',
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Text('First image not found');
                    },
                  ),
                ),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  print('Second Dice Clicked');
                },
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Image.asset(
                    'images/dice2.png',
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Text('Second image not found');
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}