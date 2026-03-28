import 'package:flutter/material.dart';

import '../../core/routes/app_routes.dart';
import '../../core/routes/route_names.dart';
import '../../widgets/common_widgets/search_field.dart';
import '../../widgets/default_widgets/default_item.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          const SearchField(
            hintText: 'Search for products',
          ),
          const SizedBox(height: 24),
          Text(
            'Recent Searches',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const <Widget>[
              Chip(label: Text('Gift box')),
              Chip(label: Text('Photo frame')),
              Chip(label: Text('Wedding hoop')),
              Chip(label: Text('Kids gifts')),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Suggested Products',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          DefaultItem(
            title: 'Golden Gift Box',
            price: 'EGP 140',
            description: 'Search result placeholder ready for API response.',
            onAddToCart: () {
              AppRoutes.pushNamed(context, RouteNames.cart);
            },
            onFavoriteTap: () {
              AppRoutes.pushNamed(context, RouteNames.saved);
            },
          ),
          const SizedBox(height: 12),
          DefaultItem(
            title: 'Personalized Cup',
            price: 'EGP 120',
            description: 'Search result placeholder ready for API response.',
            onAddToCart: () {
              AppRoutes.pushNamed(context, RouteNames.cart);
            },
            onFavoriteTap: () {
              AppRoutes.pushNamed(context, RouteNames.saved);
            },
          ),
        ],
      ),
    );
  }
}
