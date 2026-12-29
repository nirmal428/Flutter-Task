
import 'package:flutter/material.dart';

class QuantityController extends StatelessWidget {
  final int quantity;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  const QuantityController({
    super.key,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration( 
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: onDecrease,
            icon: const Icon(Icons.remove, size: 18),
            constraints: const BoxConstraints(
              minWidth: 35,
              minHeight: 35,
            ),
          ),

          Text(
            '$quantity',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),

          IconButton(
            onPressed: onIncrease,
            icon: const Icon(Icons.add, size: 18),
            constraints: const BoxConstraints(
              minWidth: 35,
              minHeight: 35,
            ),
          ),
        ],
      ),
    );
  }
}

