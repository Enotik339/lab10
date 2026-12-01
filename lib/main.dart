
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

// 1 екран
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  // Поле введення тексту
  final TextEditingController controller = TextEditingController();

  // Розмір тексту
  double textSize = 24;

  // Вивід повідомлення
  void showMessage(String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  // Перехід на екран перегляду
  void openPreview() async {

    if (controller.text.trim().isEmpty) {
      showMessage('Спочатку введіть текст');
      return;
    }

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return PreviewPage(
            text: controller.text,
            size: textSize,
          );
        },
      ),
    );

    // Перевірка натискання кнопок
    if (!mounted) return;

    if (result == 'ok') {
      showMessage('Cool!');
    } else if (result == 'cancel') {
      showMessage("Let's try something else");
    } else {
      showMessage("Don't know what to say");
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Text Editor'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            const SizedBox(height: 20),

            // Зображення робота
            Image.network(
              'https://emojiisland.com/cdn/shop/products/Robot_Emoji_Icon_abe1111a-1293-4668-bdf9-9ceb05cff58e_large.png?v=1571606090',
              width: 110,
              height: 110,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.smart_toy,
                  size: 100,
                );
              },
            ),

            const SizedBox(height: 25),

            const Text(
              'Введіть свій текст',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Поле введення тексту
            TextField(
              controller: controller,
              maxLines: 2,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Напишіть щось...',
              ),
            ),

            const SizedBox(height: 25),

            // Розмір тексту
            Text(
              'Розмір тексту: ${textSize.toInt()}',
              style: const TextStyle(fontSize: 18),
            ),

            Slider(
              value: textSize,
              min: 12,
              max: 50,
              divisions: 38,
              onChanged: (value) {
                setState(() {
                  textSize = value;
                });
              },
            ),

            const SizedBox(height: 20),

            // Кнопка переходу на Preview
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: openPreview,
                child: const Text('Preview'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Другий екран
class PreviewPage extends StatelessWidget {

  final String text;
  final double size;

  const PreviewPage({
    super.key,
    required this.text,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Preview'),
        centerTitle: true,
      ),

      body: Column(
        children: [

          // Показування введеного тексту
          Expanded(
            child: Center(
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: size,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // Дві кнопки внизу екрана
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                // Повернення з результатом
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context, 'ok');
                  },
                  child: const Text('Ok'),
                ),

                // Повернення з результатом Cancel
                OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context, 'cancel');
                  },
                  child: const Text('Cancel'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
