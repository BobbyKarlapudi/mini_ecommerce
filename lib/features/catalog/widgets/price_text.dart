import 'package:flutter/material.dart';

class PriceText extends StatelessWidget {
  final double price;
  const PriceText({super.key, required this.price});
  @override
  Widget build(BuildContext context) {
    return Text('₹ ${price.toStringAsFixed(2)}',
        style: Theme.of(context).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w600));
  }
}
