import 'package:flutter/material.dart';

import '../../core/routes/app_routes.dart';
import '../../core/routes/route_names.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          _NotificationCard(
            title: 'Order Confirmed',
            subtitle: 'Your order has been placed successfully.',
            onTap: () {
              AppRoutes.pushNamed(context, RouteNames.orderTracking);
            },
          ),
          SizedBox(height: 12),
          _NotificationCard(
            title: 'New Offer',
            subtitle: 'A seasonal promotion is available now.',
            onTap: () {
              AppRoutes.pushNamed(context, RouteNames.products);
            },
          ),
          SizedBox(height: 12),
          _NotificationCard(
            title: 'Delivery Update',
            subtitle: 'Your package is out for delivery.',
            onTap: () {
              AppRoutes.pushNamed(context, RouteNames.orderTracking);
            },
          ),
        ],
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.grey.shade300,
          child: const Icon(Icons.notifications_none_rounded),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }
}
