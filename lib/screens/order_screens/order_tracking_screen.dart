import 'package:flutter/material.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> steps = <String>[
      'Order Placed',
      'Confirmed',
      'Processing',
      'Out for Delivery',
      'Delivered',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Tracking'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: steps.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (BuildContext context, int index) {
          final bool isCompleted = index <= 2;

          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: isCompleted
                    ? Theme.of(context).colorScheme.primary
                    : Colors.grey.shade300,
                child: Icon(
                  isCompleted ? Icons.check : Icons.radio_button_unchecked,
                  color: isCompleted
                      ? Theme.of(context).colorScheme.onPrimary
                      : Colors.grey.shade700,
                ),
              ),
              title: Text(steps[index]),
              subtitle: Text(
                isCompleted
                    ? 'Step completed successfully.'
                    : 'Waiting for next update.',
              ),
            ),
          );
        },
      ),
    );
  }
}
