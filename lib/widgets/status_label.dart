import 'package:flutter/material.dart';

class StatusLabel
    extends StatelessWidget {
  final String text;
  final Color color;

  const StatusLabel({
    super.key,
    required this.text,
    required this.color,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(
          alpha: 0.12,
        ),
        borderRadius:
            BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontWeight:
              FontWeight.w600,
        ),
      ),
    );
  }
}
