import 'package:flutter/material.dart';

class Search extends StatelessWidget {
  final String searchId;
  const Search({
    super.key,
    required this.searchId,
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