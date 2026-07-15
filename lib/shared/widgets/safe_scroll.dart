import 'package:flutter/material.dart';

class SafeScroll extends StatelessWidget { // <-- Changed this line
  final Widget child;
  final double topSpacing;
  final double bottomSpacing;
  final double horizontalSpacing;
  final ScrollController? controller;

  const SafeScroll({
    super.key, 
    required this.child,
    this.topSpacing = 0,
    this.bottomSpacing = 0,
    this.horizontalSpacing = 0,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return SingleChildScrollView(
      controller: controller,
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.only(
        top: size.height * 0.01 + topSpacing,
        bottom: size.height * 0.01 + bottomSpacing,
        left: size.width * 0.01 + horizontalSpacing,
        right: size.width * 0.01 + horizontalSpacing,
      ),
      child: child, // <-- Make sure to actually include the child!
    );
  }
}