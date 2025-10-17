import 'package:flutter/material.dart';

class VerticalLine extends StatelessWidget {
  const VerticalLine({super.key});

  @override
  Widget build(BuildContext context) {
    return VerticalDivider(
      color: Colors.black,
      thickness: 0.1,
      indent: 10,
      endIndent: 10,
    );
  }
}
