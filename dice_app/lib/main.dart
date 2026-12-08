import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const DiceApp());
}

class DiceApp extends StatelessWidget {
  const DiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DicePage(),
    );
  }
}

class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  int leftDice = 1;
  int rightDice = 1;

  final Random random = Random();

  Color backgroundColor = Colors.deepPurple;

  final List<Color> colors = [
    Colors.deepPurple,
    Colors.blue,
    Colors.pink,
    Colors.teal,
    Colors.orange,
    Colors.indigo,
    Colors.red,
    Colors.green,
  ];

  void rollDice(int diceNumber) {
    setState(() {
      if (diceNumber == 1) {
        leftDice = random.nextInt(6) + 1;
      } else {
        rightDice = random.nextInt(6) + 1;
      }

      backgroundColor =
          colors[random.nextInt(colors.length)];
    });
  }

  Widget buildDice(int number) {
    const positions = {
      1: [4],
      2: [0, 8],
      3: [0, 4, 8],
      4: [0, 2, 6, 8],
      5: [0, 2, 4, 6, 8],
      6: [0, 2, 3, 5, 6, 8],
    };

    return Container(
      width: 140,
      height: 140,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(3, 5),
          ),
        ],
      ),
      child: GridView.count(
        crossAxisCount: 3,
        physics: const NeverScrollableScrollPhysics(),
        children: List.generate(9, (index) {
          return Center(
            child: Container(
              width: 19,
              height: 19,
              decoration: BoxDecoration(
                color: positions[number]!.contains(index)
                    ? Colors.black87
                    : Colors.transparent,
                shape: BoxShape.circle,
              ),
            ),
          );
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text('Dice App'),
        centerTitle: true,
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Tap a Dice to Roll!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () => rollDice(1),
                  child: buildDice(leftDice),
                ),
                const SizedBox(width: 25),
                GestureDetector(
                  onTap: () => rollDice(2),
                  child: buildDice(rightDice),
                ),
              ],
            ),
            const SizedBox(height: 35),
            Text(
              'First Dice: $leftDice',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
            Text(
              'Second Dice: $rightDice',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}