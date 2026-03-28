import 'package:flutter/material.dart';

import 'default_button.dart';

class DefaultItem extends StatelessWidget {
  const DefaultItem({
    super.key,
    required this.title,
    required this.price,
    this.description = 'Placeholder product card ready for API-driven content.',
    this.onTap,
    this.onAddToCart,
    this.isFavorite = false,
    this.onFavoriteTap,
  });

  final String title;
  final String price;
  final String description;
  final VoidCallback? onTap;
  final VoidCallback? onAddToCart;
  final bool isFavorite;
  final VoidCallback? onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Stack(
                children: <Widget>[
                  Container(
                    height: 120,
                    width: double.infinity,
                    color: Colors.grey.shade300,
                  ),
                  PositionedDirectional(
                    top: 8,
                    end: 8,
                    child: IconButton.filledTonal(
                      onPressed: onFavoriteTap,
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : null,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 6),
              Text(
                description,
                style: Theme.of(context).textTheme.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Text(
                price,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 12),
              DefaultButton(
                text: 'Add to Cart',
                onPressed: onAddToCart,
                height: 44,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
