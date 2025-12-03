import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'config/providers/ConfigProvider.dart';
import 'config/theme_manager.dart';
import 'core/prefs_manager/prefs_manager.dart';
import 'core/resources/routes_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefsManager.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<ConfigProvider>(create: (_) => ConfigProvider()),
      ],
      child: const NewsRoot(),
    ),
  );
}

class NewsRoot extends StatelessWidget {
  const NewsRoot({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = context.watch<ConfigProvider>().currentTheme;

    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, __) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          routes: RoutesManager.routes,
          initialRoute: RoutesManager.splashScreen,
          theme: ThemeManager.light,
          darkTheme: ThemeManager.dark,
          themeMode: themeController,
        );
      },
    );
  }
}
