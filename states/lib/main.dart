import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'color_provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ColorProvider>(
      create: (_) => ColorProvider(),
      child: const MaterialApp(home: ColorSwitcherPage()),
    );
  }
}

class ColorSwitcherPage extends StatelessWidget {
  const ColorSwitcherPage({super.key});

  @override
  Widget build(BuildContext context) {
    final color = context.watch<ColorProvider>().color;
    return Scaffold(
      appBar: AppBar(title: const Text('flutter states')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 200, height: 200, color: color),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () =>
                      context.read<ColorProvider>().setColor(Colors.red),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text('Red'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () =>
                      context.read<ColorProvider>().setColor(Colors.green),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  child: const Text(''),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () =>
                      context.read<ColorProvider>().setColor(Colors.blue),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: const Text(''),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () =>
                      context.read<ColorProvider>().setColor(Colors.yellow),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow,
                  ),
                  child: const Text(''),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
