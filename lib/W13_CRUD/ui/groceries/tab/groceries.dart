import 'package:flutter/material.dart';

class Groceries extends StatelessWidget {
  final String groceriesId;
  const Groceries({
    super.key,
    required this.groceriesId,
    });

  @override
  Widget build(BuildContext context) {
    return  Container(
      color: Colors.blueAccent ,
      child: Center(
        child: TextFormField(
          
        ),
      ),
    );
  }
}