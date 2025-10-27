import 'package:flutter/material.dart';

class Pavlova extends StatelessWidget {
  const Pavlova({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tabell_Activity 1'),
        backgroundColor: Colors.pinkAccent,
      ),
      body: SingleChildScrollView( // ✅ makes the content scrollable
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ✅ Responsive image with fixed height
            Image.asset(
              'assets/pavlova1.jpg',
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),

            // ✅ Content section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Strawberry Pavlova',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  const Text(
                    'Pavlova is a meringue-based dessert named after the Russian ballerina Anna Pavlova. '
                    'It features a crisp crust and soft, light inside, topped with fruit and whipped cream.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ✅ Center rating row
                  Center(child: buildRatingRow()),
                  const SizedBox(height: 24),

                  // ✅ Row of icon tabs
                  buildRowTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ⭐ Rating row (stars + review text)
  Widget buildRatingRow() => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: List.generate(
              5,
              (index) => Icon(
                index < 3 ? Icons.star : Icons.star_border,
                color: Colors.yellow[700],
                size: 22,
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Text(
            "90 Reviews",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      );

  // ⏱ Icon + Label + Value tab
  Widget buildIconTab(IconData icon, String label, String value) => Column(
        children: [
          Icon(icon, color: Colors.pinkAccent, size: 30),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 13,
            ),
          ),
        ],
      );

  // 🍽 Row of all info tabs (Prep, Cook, Feeds)
  Widget buildRowTab() => Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          buildIconTab(Icons.timer_outlined, "PREP", "25 min"),
          buildIconTab(Icons.restaurant, "COOK", "1 hr"),
          buildIconTab(Icons.people_alt_outlined, "FEEDS", "4–6"),
        ],
      );
}
