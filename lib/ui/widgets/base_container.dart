import 'package:flutter/material.dart';

class BaseContainer extends StatelessWidget {
  const BaseContainer({super.key, required this.child, required this.height});

  final Widget child;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
        width: double.infinity,
        height: height,
        margin: const EdgeInsets.symmetric(horizontal: 16).copyWith(bottom: 10),
        padding: const EdgeInsets.symmetric(vertical: 8).copyWith(left: 12),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: child);
  }
}
