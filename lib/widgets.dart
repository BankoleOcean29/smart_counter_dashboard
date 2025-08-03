import 'package:flutter/material.dart';

class CounterCard extends StatefulWidget {
  final String title;
  final int counter;
  final Color color;

  const CounterCard(this.title, this.counter, this.color, {super.key});

  @override
  CounterCardState createState() => CounterCardState();
}

class CounterCardState extends State<CounterCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: widget.color,
      child: Column(
        children: [
          Text(widget.title),
          SizedBox(height: 20),
          Text(widget.counter.toString()),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    widget.counter - 1;
                  });
                },
                child: Icon(Icons.minimize),
              ),
              ElevatedButton(onPressed: () {
                setState(() {
                  widget.counter + 1;
                });
                },
                  child: Icon(Icons.add)),
            ],
          ),
        ],
      ),
    );
  }
}
