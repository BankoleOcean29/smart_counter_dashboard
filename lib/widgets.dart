import 'package:flutter/material.dart';

class CounterCard extends StatefulWidget {
  final String title;
  final Color color;

  const CounterCard(this.title, this.color, {super.key});

  @override
  CounterCardState createState() => CounterCardState();
}

class CounterCardState extends State<CounterCard> {
  late int _counter = 0;

  void _increment() {
    setState(() {
      _counter++;
    });
  }

  void _decrement() {
    setState(() {
      _counter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: widget.color,
      child: Column(
        children: [
          Text(widget.title),
          SizedBox(height: 20),
          Text(_counter.toString()),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                onPressed: _decrement,
                child: Icon(Icons.minimize),
              ),
              ElevatedButton(onPressed: _increment,
                  child: Icon(Icons.add)),
            ],
          ),
        ],
      ),
    );
  }
}
