import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/responsive/responsive_builder.dart';
import '../../core/responsive/screen_size.dart';
import '../../core/routes/app_routes.dart';
import '../../core/routes/route_names.dart';
import '../../cubits/general/account_screen_cubit.dart';
import '../../widgets/common_widgets/account_list_item.dart';
import '../../widgets/special_widgets/default_account_details.dart';
import '../../widgets/special_widgets/profile_image_bottom_sheet.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  String? _profileImagePath;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AccountScreenCubit>(
      create: (_) => AccountScreenCubit(),
      child: BlocBuilder<AccountScreenCubit, AccountScreenState>(
        builder: (BuildContext context, AccountScreenState state) {
          final AccountScreenCubit cubit = context.read<AccountScreenCubit>();

          return Scaffold(
            appBar: AppBar(
              title: const Text('Account'),
              actions: <Widget>[
                IconButton(
                  onPressed: () {
                    AppRoutes.pushNamed(context, RouteNames.settings);
                  },
                  icon: const Icon(Icons.settings_outlined),
                ),
              ],
            ),
            body: ResponsiveBuilder(
              builder: (BuildContext context, ScreenSizeInfo screenSizeInfo) {
                final EdgeInsets padding = EdgeInsets.all(
                  screenSizeInfo.isTablet ? 24 : 16,
                );

                final List<Widget> sectionCards = <Widget>[
                  _AccountSection(
                    title: 'ACCOUNT',
                    children: <Widget>[
                      AccountListItem(
                        title: 'Login and Security',
                        onTap: () {
                          AppRoutes.pushNamed(context, RouteNames.login);
                        },
                      ),
                      AccountListItem(
                        title: 'Payment Method',
                        onTap: () {
                          AppRoutes.pushNamed(context, RouteNames.checkout);
                        },
                      ),
                      AccountListItem(
                        title: 'Invite Friends',
                        onTap: () {
                          AppRoutes.pushNamed(context, RouteNames.onboarding);
                        },
                      ),
                      AccountListItem(
                        title: 'Switch Account',
                        onTap: () {
                          AppRoutes.pushNamed(context, RouteNames.signup);
                        },
                      ),
                    ],
                  ),
                  _AccountSection(
                    title: 'ORDERS AND ADDRESSES',
                    children: <Widget>[
                      AccountListItem(
                        title: 'My Orders',
                        onTap: () {
                          AppRoutes.pushNamed(context, RouteNames.orderTracking);
                        },
                      ),
                      AccountListItem(
                        title: 'My Addresses',
                        onTap: () {
                          AppRoutes.pushNamed(context, RouteNames.addressBook);
                        },
                      ),
                      AccountListItem(
                        title: 'Recently Viewed',
                        onTap: () {
                          AppRoutes.pushNamed(context, RouteNames.viewedProducts);
                        },
                      ),
                    ],
                  ),
                  _AccountSection(
                    title: 'SETTINGS',
                    children: <Widget>[
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Notifications'),
                        value: state.notificationsEnabled,
                        onChanged: (_) => cubit.toggleNotifications(),
                      ),
                      AccountListItem(
                        title: 'Language',
                        onTap: () {
                          AppRoutes.pushNamed(context, RouteNames.appLanguage);
                        },
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Dark Mode'),
                        value: state.isDarkModeEnabled,
                        onChanged: (_) => cubit.toggleDarkMode(),
                      ),
                    ],
                  ),
                  const _AccountSection(
                    title: 'POLICIES',
                    children: <Widget>[
                      AccountListItem(title: 'Privacy Policy'),
                      AccountListItem(title: 'Terms and Conditions'),
                    ],
                  ),
                  const _AccountSection(
                    title: 'SUPPORT',
                    children: <Widget>[
                      AccountListItem(title: 'Help Center'),
                      AccountListItem(title: 'Contact Us'),
                    ],
                  ),
                ];

                return SingleChildScrollView(
                  padding: padding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      DefaultAccountDetails(
                        name: 'Qaser User',
                        email: 'user@example.com',
                        phone: '+20 000 000 0000',
                        imagePath: _profileImagePath,
                        onAvatarTap: _openProfileImageBottomSheet,
                        onEditTap: () {
                          AppRoutes.pushNamed(context, RouteNames.editProfile);
                        },
                      ),
                      const SizedBox(height: 16),
                      if (screenSizeInfo.isTablet)
                        Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: sectionCards
                              .map(
                                (Widget card) => SizedBox(
                                  width: (screenSizeInfo.width - 64) / 2,
                                  child: card,
                                ),
                              )
                              .toList(growable: false),
                        )
                      else
                        Column(
                          children: sectionCards
                              .map(
                                (Widget card) => Padding(
                                  padding: const EdgeInsets.only(bottom: 16),
                                  child: card,
                                ),
                              )
                              .toList(growable: false),
                        ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Future<void> _openProfileImageBottomSheet() async {
    final String? imagePath = await ProfileImageBottomSheet.show(
      context,
      imagePath: _profileImagePath,
      onImagePicked: (String? value) {
        setState(() {
          _profileImagePath = value;
        });
      },
    );

    if (!mounted || imagePath == null) {
      return;
    }

    setState(() {
      _profileImagePath = imagePath;
    });
  }
}

class _AccountSection extends StatelessWidget {
  const _AccountSection({
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(title, style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }
}
