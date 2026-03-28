import 'package:flutter/material.dart';

class DefaultAccountDetails extends StatelessWidget {
  const DefaultAccountDetails({
    super.key,
    required this.name,
    required this.email,
    this.phone,
    this.imagePath,
    this.onAvatarTap,
    this.onEditTap,
  });

  final String name;
  final String email;
  final String? phone;
  final String? imagePath;
  final VoidCallback? onAvatarTap;
  final VoidCallback? onEditTap;

  @override
  Widget build(BuildContext context) {
    final bool hasSelectedImage = (imagePath ?? '').isNotEmpty;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: <Widget>[
            InkWell(
              onTap: onAvatarTap,
              borderRadius: BorderRadius.circular(20),
              child: Ink(
                height: 72,
                width: 72,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  hasSelectedImage ? Icons.photo_camera_back_outlined : Icons.person_outline,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    name,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    email,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  if (phone != null && phone!.isNotEmpty) ...<Widget>[
                    const SizedBox(height: 4),
                    Text(
                      phone!,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                  if (hasSelectedImage) ...<Widget>[
                    const SizedBox(height: 4),
                    Text(
                      'Profile image selected',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ],
              ),
            ),
            IconButton(
              onPressed: onEditTap,
              icon: const Icon(Icons.edit_outlined),
            ),
          ],
        ),
      ),
    );
  }
}
