import 'package:flutter/material.dart';
import 'package:winclub/utils/function/function_utils.dart';

class CapLimitCard extends StatelessWidget {
  final double capValue;
  final String title;
  final Color color;

  const CapLimitCard(
      {super.key,
      required this.capValue,
      required this.title,
      this.color = Colors.black});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x11000000),
            blurRadius: 12,
            offset: Offset(0, 6),
          )
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            FunctionUtils().formatNumber(capValue),
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color, // Blue
            ),
          ),
        ],
      ),
    );
  }
}
