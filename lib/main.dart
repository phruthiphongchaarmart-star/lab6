import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navigator Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      home: FirstScreen(),
    );
  }
}

// ---------------------- First Screen ----------------------
class FirstScreen extends StatefulWidget {
  @override
  _FirstScreenState createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final List<String> words = [
    "SmoothJob",
    "DamnSport",
    "ShortsFlight",
    "DayFirm",
    "CoastSource",
    "BrainDrive",
    "LightCliff",
    "BrownFuel"
  ];
  final Set<String> favorites = {};

  void _toggleFavorite(String word) {
    setState(() {
      if (favorites.contains(word)) {
        favorites.remove(word);
      } else {
        favorites.add(word);
      }
    });
  }

  void _addWord() {
    setState(() {
      words.add("NewWord ${words.length + 1}");
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Welcome to Flutter")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: words.length,
              itemBuilder: (context, index) {
                final word = words[index];
                final alreadyFavorite = favorites.contains(word);
                return ListTile(
                  title: Text(word),
                  trailing: IconButton(
                    icon: Icon(
                      alreadyFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: alreadyFavorite ? Colors.red : null,
                    ),
                    onPressed: () => _toggleFavorite(word),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ThirdScreen(word: word),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SecondScreen(favorites: favorites),
                ),
              );
            },
            child: const Text("Yep!"),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addWord,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// ---------------------- Second Screen ----------------------
class SecondScreen extends StatelessWidget {
  final Set<String> favorites;

  const SecondScreen({super.key, required this.favorites});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Second Screen")),
      body: ListView(
        children: favorites
            .map((word) => ListTile(
                  title: Text(word),
                  trailing: const Icon(Icons.favorite, color: Colors.red),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ThirdScreen(word: word),
                      ),
                    );
                  },
                ))
            .toList(),
      ),
    );
  }
}

// ---------------------- Third Screen ----------------------
class ThirdScreen extends StatelessWidget {
  final String word;

  const ThirdScreen({super.key, required this.word});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Third Screen")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(word, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 10),
            const Text("Do you like this word?"),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: () {}, child: const Text("Yep!")),
                const SizedBox(width: 10),
                ElevatedButton(onPressed: () {}, child: const Text("Nope.")),
              ],
            )
          ],
        ),
      ),
    );
  }
}
