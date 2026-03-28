import 'package:flutter/material.dart';

import '../../core/responsive/responsive_builder.dart';
import '../../core/responsive/screen_size.dart';
import '../../core/routes/app_routes.dart';
import '../../core/routes/route_names.dart';
import '../../widgets/common_widgets/all_category_tab.dart';
import '../../widgets/default_widgets/default_item.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> productNames = <String>[
      'Elegant Cup',
      'Gift Hoop',
      'Decorative Box',
      'Luxury Napkins',
      'Photo Frame',
      'Kids Collection',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
      ),
      body: ResponsiveBuilder(
        builder: (BuildContext context, ScreenSizeInfo screenSizeInfo) {
          return Column(
            children: <Widget>[
              Padding(
                padding: EdgeInsets.all(screenSizeInfo.isTablet ? 24 : 16),
                child: AllCategoryTab(
                  categories: const <String>[
                    'All',
                    'Featured',
                    'Best Seller',
                    'Latest',
                    'Offers',
                  ],
                  selectedCategory: 'All',
                  onSelected: (_) {
                    AppRoutes.pushNamed(context, RouteNames.search);
                  },
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: EdgeInsets.fromLTRB(
                    screenSizeInfo.isTablet ? 24 : 16,
                    0,
                    screenSizeInfo.isTablet ? 24 : 16,
                    16,
                  ),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: screenSizeInfo.isTablet ? 3 : 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: screenSizeInfo.isTablet ? 0.62 : 0.6,
                  ),
                  itemCount: productNames.length,
                  itemBuilder: (BuildContext context, int index) {
                    return DefaultItem(
                      title: productNames[index],
                      price: 'EGP ${150 + (index * 10)}',
                      onAddToCart: () {
                        AppRoutes.pushNamed(context, RouteNames.cart);
                      },
                      onFavoriteTap: () {
                        AppRoutes.pushNamed(context, RouteNames.saved);
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
