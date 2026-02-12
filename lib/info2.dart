import 'package:flutter/material.dart';

class info2 extends StatelessWidget {
  final String value;
  final String info;
  final IconData icondata;

  const info2({
    super.key,
    required this.value,
    required this.info,
    required this.icondata,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      child: Container(
        height: 150,
        width: 115,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Icon(icondata),
              SizedBox(height: 10),
              Text(
                info,
                style: (TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              ),
              SizedBox(height: 10),
              Text(value),
            ],
          ),
        ),
      ),
    );
  }
}
