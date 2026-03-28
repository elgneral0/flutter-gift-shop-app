import 'package:flutter/material.dart';

import '../../core/responsive/responsive_builder.dart';
import '../../core/responsive/screen_size.dart';
import '../../core/routes/app_routes.dart';
import '../../core/routes/route_names.dart';
import '../../widgets/common_widgets/all_category_tab.dart';
import '../../widgets/common_widgets/photo_category.dart';
import '../../widgets/common_widgets/search_field.dart';
import '../../widgets/default_widgets/default_item.dart';
import '../../widgets/default_widgets/default_slider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Qaser al hadaya'),
        actions: <Widget>[
          IconButton(
            onPressed: () {
              AppRoutes.pushNamed(context, RouteNames.notifications);
            },
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          IconButton(
            onPressed: () {
              AppRoutes.pushNamed(context, RouteNames.account);
            },
            icon: const Icon(Icons.person_outline_rounded),
          ),
          IconButton(
            onPressed: () {
              AppRoutes.pushNamed(context, RouteNames.cart);
            },
            icon: const Icon(Icons.shopping_bag_outlined),
          ),
        ],
      ),
      body: ResponsiveBuilder(
        builder: (BuildContext context, ScreenSizeInfo screenSizeInfo) {
          final EdgeInsets padding = EdgeInsets.symmetric(
            horizontal: screenSizeInfo.isTablet ? 24 : 16,
            vertical: 16,
          );

          return SingleChildScrollView(
            padding: padding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SearchField(
                  readOnly: true,
                  hintText: 'Search gifts, boxes, and accessories',
                  onTap: () {
                    AppRoutes.pushNamed(context, RouteNames.search);
                  },
                ),
                const SizedBox(height: 16),
                DefaultSlider(
                  items: const <DefaultSliderItemData>[
                    DefaultSliderItemData(
                      title: 'Seasonal Offers',
                      subtitle:
                          'Professional e-commerce skeleton with a reusable slider placeholder.',
                    ),
                    DefaultSliderItemData(
                      title: 'Wedding Collection',
                      subtitle:
                          'A placeholder promotional slide ready for API-driven banners.',
                    ),
                  ],
                  onButtonPressed: (_) {
                    AppRoutes.pushNamed(context, RouteNames.products);
                  },
                ),
                const SizedBox(height: 24),
                if (screenSizeInfo.isTablet)
                  _HomeTabletSections(screenSizeInfo: screenSizeInfo)
                else
                  const _HomeMobileSections(),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _HomeMobileSections extends StatelessWidget {
  const _HomeMobileSections();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _HomeCategorySection(isTablet: false),
        const SizedBox(height: 24),
        _HomeFeaturedSection(isTablet: false),
      ],
    );
  }
}

class _HomeTabletSections extends StatelessWidget {
  const _HomeTabletSections({
    required this.screenSizeInfo,
  });

  final ScreenSizeInfo screenSizeInfo;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Expanded(
          flex: 5,
          child: _HomeCategorySection(isTablet: true),
        ),
        const SizedBox(width: 24),
        Expanded(
          flex: 6,
          child: _HomeFeaturedSection(isTablet: screenSizeInfo.isTablet),
        ),
      ],
    );
  }
}

class _HomeCategorySection extends StatelessWidget {
  const _HomeCategorySection({
    required this.isTablet,
  });

  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'Categories',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        AllCategoryTab(
          categories: const <String>[
            'Cups',
            'Hoop',
            'Photo Frames',
            'Boxes',
            'Napkins',
          ],
          selectedCategory: 'Cups',
          onSelected: (_) {
            AppRoutes.pushNamed(context, RouteNames.products);
          },
        ),
        const SizedBox(height: 16),
        if (isTablet)
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: <Widget>[
              _buildPhotoCategory(context, 'Cups'),
              _buildPhotoCategory(context, 'Wedding Hoops'),
              _buildPhotoCategory(context, 'Gift Boxes'),
              _buildPhotoCategory(context, 'Napkins'),
            ],
          )
        else
          SizedBox(
            height: 156,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: <Widget>[
                _buildPhotoCategory(context, 'Cups'),
                const SizedBox(width: 12),
                _buildPhotoCategory(context, 'Wedding Hoops'),
                const SizedBox(width: 12),
                _buildPhotoCategory(context, 'Gift Boxes'),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildPhotoCategory(BuildContext context, String title) {
    return PhotoCategory(
      title: title,
      onTap: () {
        AppRoutes.pushNamed(context, RouteNames.products);
      },
    );
  }
}

class _HomeFeaturedSection extends StatelessWidget {
  const _HomeFeaturedSection({
    required this.isTablet,
  });

  final bool isTablet;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> items = <Map<String, String>>[
      <String, String>{'title': 'Luxury Gift Box', 'price': 'EGP 250'},
      <String, String>{'title': 'Wedding Hoop Design', 'price': 'EGP 340'},
      <String, String>{'title': 'Custom Photo Frame', 'price': 'EGP 180'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                'Featured Products',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            TextButton(
              onPressed: () {
                AppRoutes.pushNamed(context, RouteNames.products);
              },
              child: const Text('See All'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (isTablet)
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final int crossAxisCount = constraints.maxWidth >= 520 ? 2 : 1;

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: crossAxisCount == 2 ? 0.55 : 0.95,
                ),
                itemCount: items.length,
                itemBuilder: (BuildContext context, int index) {
                  return _buildItem(context, items[index]);
                },
              );
            },
          )
        else
          Column(
            children: items
                .map(
                  (Map<String, String> item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _buildItem(context, item),
                  ),
                )
                .toList(growable: false),
          ),
      ],
    );
  }

  Widget _buildItem(BuildContext context, Map<String, String> item) {
    return DefaultItem(
      title: item['title']!,
      price: item['price']!,
      onTap: () {
        AppRoutes.pushNamed(context, RouteNames.products);
      },
      onAddToCart: () {
        AppRoutes.pushNamed(context, RouteNames.cart);
      },
    );
  }
}
