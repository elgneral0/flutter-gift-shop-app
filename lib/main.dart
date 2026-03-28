import 'package:flutter/material.dart';
import 'core/di/service_locator.dart';
import 'core/routes/app_routes.dart';
import 'core/routes/route_generator.dart';
import 'core/routes/route_names.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ServiceLocator.init();
  runApp(const QaserAlHadayaApp());
}

class QaserAlHadayaApp extends StatelessWidget {
  const QaserAlHadayaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: AppRoutes.navigatorKey,
      title: 'Qaser al hadaya',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
      ),
      initialRoute: RouteNames.home,
      onGenerateRoute: RouteGenerator.generateRoute,
    );
  }
}
