import 'package:flutter/material.dart';

Widget buildStatisticRow({
  required String label,
  required String value,
  required IconData icon,
  required Color color,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: Row(
      children: [
        Icon(icon, color: color, size: 30),
        SizedBox(width: 16),
        Expanded(
          child: Text(
            '$label: $value',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    ),
  );
}
