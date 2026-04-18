import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:get/get.dart';
import 'package:dajajati/features/shared/controllers/theme_controller.dart';
import 'package:dajajati/ui/themes/dark.dart';
import 'package:dajajati/ui/themes/light.dart';

import '../ui/app_routes.dart';
import 'core/translation/app_translations.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final botToastBuilder = BotToastInit();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      id: 'themeMode',
      builder: (controller) {
        return GetMaterialApp(
          key: ValueKey(controller.theme),
          title: 'Dajajati',
          navigatorKey: AppRoutes.navigatorKey,
          locale: Get.locale,
          localizationsDelegates: const [FormBuilderLocalizations.delegate],
          translations: AppTranslations(),
          debugShowCheckedModeBanner: false,
          initialRoute: AppRoutes.testLiveActivityRoute,
          getPages: AppRoutes.pages,
          themeMode: controller.theme,
          theme: lightTheme,
          darkTheme: darkTheme,
          navigatorObservers: [BotToastNavigatorObserver()],
          builder: (context, child) {
            SystemChrome.setPreferredOrientations([
              DeviceOrientation.portraitUp,
              DeviceOrientation.portraitDown,
              DeviceOrientation.landscapeLeft,
              DeviceOrientation.landscapeRight,
            ]);

            child = botToastBuilder(context, child);
            return child;
          },
        );
      },
    );
  }
}
