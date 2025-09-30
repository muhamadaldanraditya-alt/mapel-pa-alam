import 'package:flutter/material.dart';

class LongList extends StatelessWidget {
  const LongList({super.key});

  @override
  Widget build(BuildContext context) {
    final List <String> items = List<String>.generate(100, (i) => 'item $i');

    return Scaffold(
      appBar: AppBar(title: const Text('Long list')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.list_alt),
            title: Text(
            items[index],
            style: TextStyle(
              color: index % 10 == 0 ? Colors.blue : Colors.black,
            ),),
          );
        },
      ),
    );
  }
}