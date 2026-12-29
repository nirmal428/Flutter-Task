
import 'package:flutter/material.dart';

class OrderSummary extends StatelessWidget {
  final double subtotal;
  final double discount;
  final double deliveryCharges;
  final double totalAmount;

  const OrderSummary({
    super.key,
    required this.subtotal,
    required this.discount,
    required this.deliveryCharges,
    required this.totalAmount,
  });

  Widget summaryRow(String title, String value, {
    Color color = Colors.black87,
    bool isBold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: color,
              fontSize: 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 14,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Order Summary',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          summaryRow('Subtotal', '₹${subtotal.toStringAsFixed(2)}'),

          summaryRow(
            'Discount (10%)',
            '-₹${discount.toStringAsFixed(2)}',
            color: Colors.green,
          ),

          summaryRow(
            'Delivery Charges',
            deliveryCharges == 0
                ? 'FREE'
                : '₹${deliveryCharges.toStringAsFixed(2)}',
            color: Colors.green,
          ),

          const Divider(height: 24),

          summaryRow(
            'Total Amount',
            '₹${totalAmount.toStringAsFixed(2)}',
            isBold: true,
          ),
        ],
      ),
    );
  }
}
