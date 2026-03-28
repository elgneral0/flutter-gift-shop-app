import 'package:flutter/material.dart';

import '../../core/routes/app_routes.dart';
import '../../core/routes/route_names.dart';
import '../../widgets/common_widgets/cart_item.dart';
import '../../widgets/default_widgets/default_button.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cart'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          CartItem(
            title: 'Luxury Gift Box',
            price: 'EGP 250',
            quantity: 1,
            onTap: () {
              AppRoutes.pushNamed(context, RouteNames.products);
            },
          ),
          const SizedBox(height: 12),
          CartItem(
            title: 'Custom Photo Frame',
            price: 'EGP 180',
            quantity: 2,
            onTap: () {
              AppRoutes.pushNamed(context, RouteNames.products);
            },
          ),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Order Summary',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  const _SummaryRow(label: 'Subtotal', value: 'EGP 610'),
                  const SizedBox(height: 8),
                  const _SummaryRow(label: 'Delivery', value: 'EGP 0'),
                  const Divider(height: 24),
                  const _SummaryRow(label: 'Total', value: 'EGP 610'),
                  const SizedBox(height: 16),
                  DefaultButton(
                    text: 'Proceed to Checkout',
                    onPressed: () {
                      AppRoutes.pushNamed(context, RouteNames.checkout);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Text(label),
        Text(value, style: Theme.of(context).textTheme.titleSmall),
      ],
    );
  }
}
