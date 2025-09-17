import 'package:flutter/material.dart';

class AttractionDetailScreen extends StatelessWidget {
  final String attractionName;
  const AttractionDetailScreen({super.key, required this.attractionName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(attractionName)),
      body: Center(child: Text('Details for $attractionName')),
    );
  }
}
