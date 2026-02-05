import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Text Change App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const TextChangeScreen(),
    );
  }
}

// ---------------- SCREEN 1 ----------------
class TextChangeScreen extends StatefulWidget {
  const TextChangeScreen({super.key});

  @override
  State<TextChangeScreen> createState() => _TextChangeScreenState();
}

class _TextChangeScreenState extends State<TextChangeScreen> {
  // STATE VARIABLES
  String displayText = "Hello Flutter";
  Color textColor = Colors.blue;

  // Controller (initialized in initState)
  late TextEditingController textController;

  // 🔹 Called ONCE when screen is created
  @override
  void initState() {
    super.initState();
    textController = TextEditingController();
  }

  // Update text logic
  void changeText() {
    setState(() {
      if (textController.text.trim().isNotEmpty) {
        displayText = textController.text.trim();
        textColor = const Color.fromARGB(255, 92, 176, 236);
      } else {
        displayText = "Please enter some text";
        textColor = Colors.red;
      }
    });
  }

  // Reset logic
  void resetText() {
    setState(() {
      displayText = "Hello Flutter";
      textColor = Colors.blue;
      textController.clear();
    });
  }

  // Navigation logic
  void goToPreview() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PreviewScreen(
          text: displayText,
          color: textColor,
        ),
      ),
    );
  }

  // 🔥 VERY IMPORTANT: cleanup
  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Text Change App"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              displayText,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),

            const SizedBox(height: 25),

            TextField(
              controller: textController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Enter your text",
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: changeText,
                  child: const Text("Update"),
                ),
                OutlinedButton(
                  onPressed: resetText,
                  child: const Text("Reset"),
                ),
              ],
            ),

            const SizedBox(height: 25),

            ElevatedButton.icon(
              onPressed: goToPreview,
              icon: const Icon(Icons.arrow_forward),
              label: const Text("Go to Preview"),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- SCREEN 2 ----------------
class PreviewScreen extends StatelessWidget {
  final String text;
  final Color color;

  const PreviewScreen({
    super.key,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Preview Screen"),
      ),
      body: Center(
        child: Text(
          text,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: color,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
