import 'package:flutter/material.dart';

class LoadingManager extends StatelessWidget {
  const LoadingManager({
    super.key,
    required this.isLoading,
    required this.child,
  });
  final bool isLoading;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading) ...[
          Container(color: Color.fromRGBO(0, 0, 0, 0.7)),
          Center(child: CircularProgressIndicator(color: Colors.blue)),
        ],
      ],
    );
  }
}
