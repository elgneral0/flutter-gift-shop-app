import 'package:flutter/material.dart';

import '../../core/routes/app_routes.dart';
import '../../core/routes/route_names.dart';
import '../../widgets/common_widgets/saved_item.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          SavedItem(
            title: 'Elegant Cup Set',
            price: 'EGP 110',
            onTap: () {
              AppRoutes.pushNamed(context, RouteNames.products);
            },
          ),
          SizedBox(height: 12),
          SavedItem(
            title: 'Gift Hamper Box',
            price: 'EGP 320',
            onTap: () {
              AppRoutes.pushNamed(context, RouteNames.products);
            },
          ),
          SizedBox(height: 12),
          SavedItem(
            title: 'Family Photo Frame',
            price: 'EGP 190',
            onTap: () {
              AppRoutes.pushNamed(context, RouteNames.products);
            },
          ),
        ],
      ),
    );
  }
}
