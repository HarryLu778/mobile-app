import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:winclub/constants/app_theme.dart';
import 'package:winclub/constants/datasetting.dart';
import 'package:winclub/constants/strings.dart';
import 'package:winclub/screen/home/home.dart';
import 'package:winclub/screen/home/store/language/language_store.dart';
import 'package:winclub/screen/login/login.dart';
import 'package:winclub/screen/login/store/login_store.dart';
import 'package:winclub/screen/webview/webview_screen.dart';
import 'package:winclub/utils/function/team_helper.dart';
import 'package:winclub/utils/locale/app_localization.dart';
import 'package:winclub/utils/routes/routes.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:aad_oauth/model/config.dart';
import '../di/service_locator.dart';

final navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  final UserStore _userStore = getIt<UserStore>();
  final LanguageStore _languageStore = getIt<LanguageStore>();

  @override
  void initState() {
    super.initState();
    final config = Config(
      tenant: Strings.tenantId,
      clientId: Strings.clientId,
      scope: 'openid profile offline_access',
      navigatorKey: navigatorKey,
      loader: const SizedBox(),
      appBar: AppBar(
        title: const Text('Login Microsoft'),
      ),
      onPageFinished: (String url) async {
        if (url.contains('code=')) {
          final code = Uri.parse(url).queryParameters['code'];
          if (code != null) {
            try {
              final isLoginSuccess = await TeamsHelper().fetchAccessToken(code);
              if (isLoginSuccess) {
                _login();
              }
            } catch (e) {
              print('Error fetching access token: $e');
            }
          }
        } else if (url.contains('error=')) {
          print('Authentication error: $url');
        }
      },
    );

    DataSetting.config = config;
  }

  _login() {
    navigatorKey.currentState?.pushReplacementNamed(Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    FlutterNativeSplash.remove();
    return Observer(
      builder: (context) {
        return MaterialApp(
            navigatorKey: navigatorKey,
            debugShowCheckedModeBanner: false,
            title: Strings.appName,
            theme: AppThemeData.lightThemeData,
            routes: Routes.routes,
            locale: Locale(_languageStore.locale),
            supportedLocales: _languageStore.supportedLanguages
                .map((language) => Locale(language.locale, language.code))
                .toList(),
            localizationsDelegates: [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: const WebViewScreen()
            // Uncomment below to restore original login flow
            // home: (_userStore.authToken != '' && _userStore.authToken != null)
            //     ? HomeScreen()
            //     : LoginScreen()
            );
      },
    );
  }
}
