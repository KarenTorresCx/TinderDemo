import 'package:flutter/material.dart';

class Menu extends StatefulWidget {
  const Menu({super.key});

  @override
  State<Menu> createState() => _MenuTab();
}

class _MenuTab extends State<Menu> {
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 17, 24, 27),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(
                  Icons.replay,
                  color: Color(0xFFFFA500),
                  size: 30,
                ),
                tooltip: 'Rewind',
                onPressed: () {},
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 17, 24, 27),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(
                  Icons.close,
                  color: Color(0xFFFF0000),
                  size: 30,
                ),
                tooltip: 'Close',
                onPressed: () {},
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 17, 24, 27),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(
                  Icons.star,
                  color: Color(0xFF0000FF),
                  size: 30,
                ),
                tooltip: 'Star',
                onPressed: () {},
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 17, 24, 27),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(
                  Icons.favorite,
                  color: Color(0xFF00FF00),
                  size: 30,
                ),
                tooltip: 'Like',
                onPressed: () {},
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                color: Color.fromARGB(255, 17, 24, 27),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(
                  Icons.bolt,
                  color: Color(0xFF800080),
                  size: 30,
                ),
                tooltip: 'Boost',
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}