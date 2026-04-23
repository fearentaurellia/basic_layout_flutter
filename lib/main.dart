import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Basic Layout Flutter',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter Layout Demo'),
        ),
        body: ListView(
          children: [
            Image.asset(
              'images/wave.jpeg',
              width: 600,
              height: 240,
              fit: BoxFit.cover,
            ),
            titleSection,
            buttonSection,
            textSection,
          ],
        ),
      ),
    );
  }
}

// TITLE SECTION

Widget titleSection = Container(
  padding: const EdgeInsets.all(32),
  child: Row(
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.only(bottom: 8),
              child: const Text(
                'Wisata Gunung di Batu',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const Text(
              'Batu, Malang, Indonesia',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
      const Icon(Icons.star, color: Colors.red),
      const Text('41'),
    ],
  ),
);

// BUTTON SECTION

Widget buttonSection = Builder(
  builder: (context) {
    Color color = Theme.of(context).colorScheme.primary;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildButtonColumn(color, Icons.call, 'CALL'),
        _buildButtonColumn(color, Icons.near_me, 'ROUTE'),
        _buildButtonColumn(color, Icons.share, 'SHARE'),
      ],
    );
  },
);

Column _buildButtonColumn(Color color, IconData icon, String label) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(icon, color: color),
      const SizedBox(height: 8),
      Text(
        label,
        style: TextStyle(
          color: color,
        ),
      ),
    ],
  );
}

/// 📝 TEXT SECTION

Widget textSection = Container(
  padding: const EdgeInsets.all(32),
  child: const Text(
    'Gunung di Batu adalah destinasi wisata populer di Jawa Timur. '
    'Tempat ini menawarkan pemandangan alam yang indah, udara yang sejuk, '
    'dan berbagai aktivitas menarik bagi wisatawan.',
    softWrap: true,
  ),
);