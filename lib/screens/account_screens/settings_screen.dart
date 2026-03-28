import 'package:flutter/material.dart';

import '../../core/routes/app_routes.dart';
import '../../core/routes/route_names.dart';
import '../../widgets/common_widgets/account_list_item.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          Card(
            child: AccountListItem(
              title: 'Edit Profile',
              onTap: () {
                AppRoutes.pushNamed(context, RouteNames.editProfile);
              },
            ),
          ),
          Card(
            child: AccountListItem(
              title: 'Notifications Settings',
              onTap: () {
                AppRoutes.pushNamed(
                  context,
                  RouteNames.notificationsSettings,
                );
              },
            ),
          ),
          Card(
            child: AccountListItem(
              title: 'App Language',
              onTap: () {
                AppRoutes.pushNamed(context, RouteNames.appLanguage);
              },
            ),
          ),
          const Card(child: AccountListItem(title: 'Dark Mode')),
          const Card(child: AccountListItem(title: 'Privacy Policy')),
          const Card(child: AccountListItem(title: 'Terms and Conditions')),
        ],
      ),
    );
  }
}
