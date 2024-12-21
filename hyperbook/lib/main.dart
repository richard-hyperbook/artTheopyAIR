import 'dart:async';

import 'package:floating_bottom_navigation_bar/floating_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'auth/firebase_auth/auth_util.dart';
import 'auth/firebase_auth/firebase_user_provider.dart';
import 'backend/firebase/firebase_config.dart';
import 'backend/push_notifications/push_notifications_util.dart';
import 'backend/schema/users_record.dart';
import 'flutter_flow/flutter_flow_theme.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'flutter_flow/internationalization.dart';
import 'index.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy();
  await initFirebase();

  await FlutterFlowTheme.initialize();

  final FFAppState appState = FFAppState(); // Initialize FFAppState
  await appState.initializePersistedState();

  runApp(ChangeNotifierProvider(
    create: (BuildContext context) => appState,
    child: const MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  State<MyApp> createState() => _MyAppState();

  static _MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>()!;
}

class _MyAppState extends State<MyApp> {
  Locale? _locale;
  ThemeMode _themeMode = FlutterFlowTheme.themeMode;

  late Stream<BaseAuthUser> userStream;

  late AppStateNotifier _appStateNotifier;
  late GoRouter _router;

  final StreamSubscription<UsersRecord?> authUserSub = authenticatedUserStream.listen((_) {});
  final StreamSubscription<Future<Map<String, dynamic>>> fcmTokenSub = fcmTokenUserStream.listen((_) {});

  @override
  void initState() {
    print('(M5)');
    super.initState();
    print('(M50)');
    _appStateNotifier = AppStateNotifier.instance;
    print('(M51)');
    _router = createRouter(_appStateNotifier);
    print('(M52)');
    userStream = hyperbookFirebaseUserStream()
      ..listen((BaseAuthUser user) => _appStateNotifier.update(user));
    print('(M53)');
    jwtTokenStream.listen((_) {});
    print('(M54)');
    // SharedPreferences.setMockInitialValues({});
    Future.delayed(
      const Duration(seconds: 1),
      () {
        print('(M55)');
        _appStateNotifier.stopShowingSplashImage();

        print('(M56)');
      },
    );
    print('(M57)');

  }

  @override
  void dispose() {
    authUserSub.cancel();
    fcmTokenSub.cancel();
    super.dispose();
  }

  void setLocale(String language) {
    setState(() => _locale = createLocale(language));
  }

  void setThemeMode(ThemeMode mode) => setState(() {
        _themeMode = mode;
        FlutterFlowTheme.saveThemeMode(mode);
      });

  @override
  Widget build(BuildContext context) {
    print('(M3)');

    return MaterialApp.router(
      title: 'hyperbook',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: [
        FFLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      locale: _locale,
      supportedLocales: const <Locale>[
        Locale('en'),
      ],
      theme: ThemeData(brightness: Brightness.light),
      darkTheme: ThemeData(brightness: Brightness.dark),
      themeMode: _themeMode,
      routerConfig: _router,
    );
  }
}

class NavBarPage extends StatefulWidget {
  const NavBarPage({super.key, this.initialPage, this.page});

  final String? initialPage;
  final Widget? page;

  @override
  _NavBarPageState createState() => _NavBarPageState();
}

/// This is the private State class that goes with NavBarPage.
class _NavBarPageState extends State<NavBarPage> {
  String _currentPageName = 'hyperbook_display';
  late Widget? _currentPage;

  @override
  void initState() {
    print('(M4)');
    super.initState();
    _currentPageName = widget.initialPage ?? _currentPageName;
    _currentPage = widget.page;
  }

  @override
  Widget build(BuildContext context) {
    print('(M1)');
    final Map<String, StatefulWidget> tabs = <String, StatefulWidget>{
      'introduction': const IntroductionWidget(),
      'login': const LoginWidget(),
      'profilePage': const ProfilePageWidget(),
      'hyperbook_display': const HyperbookDisplayWidget(),
    };
    final int currentIndex = tabs.keys.toList().indexOf(_currentPageName);

    final MediaQueryData queryData = MediaQuery.of(context);
    print('(M2)');
    return Scaffold(
      body: MediaQuery(
          data: queryData
              .removeViewInsets(removeBottom: true)
              .removeViewPadding(removeBottom: true),
          child: _currentPage ?? tabs[_currentPageName]!),
      extendBody: true,
      bottomNavigationBar: FloatingNavbar(
        currentIndex: currentIndex,
        onTap: (int i) => setState(() {
          _currentPage = null;
          _currentPageName = tabs.keys.toList()[i];
        }),
        backgroundColor: FlutterFlowTheme.of(context).secondary,
        selectedItemColor: FlutterFlowTheme.of(context).tertiary,
        unselectedItemColor: FlutterFlowTheme.of(context).iconGray,
        selectedBackgroundColor: const Color(0x00000000),
        margin: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
        padding: const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
        items: <FloatingNavbarItem>[
          FloatingNavbarItem(
            customWidget: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(
                  FFIcons.kbookReader,
                  color: currentIndex == 0
                      ? FlutterFlowTheme.of(context).tertiary
                      : FlutterFlowTheme.of(context).iconGray,
                  size: 24.0,
                ),
                Text(
                  'Introduction',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: currentIndex == 0
                        ? FlutterFlowTheme.of(context).tertiary
                        : FlutterFlowTheme.of(context).iconGray,
                    fontSize: 11.0,
                  ),
                ),
              ],
            ),
          ),
          FloatingNavbarItem(
            customWidget: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(
                  Icons.login,
                  color: currentIndex == 1
                      ? FlutterFlowTheme.of(context).tertiary
                      : FlutterFlowTheme.of(context).iconGray,
                  size: 24.0,
                ),
                Text(
                  'Login',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: currentIndex == 1
                        ? FlutterFlowTheme.of(context).tertiary
                        : FlutterFlowTheme.of(context).iconGray,
                    fontSize: 11.0,
                  ),
                ),
              ],
            ),
          ),
          FloatingNavbarItem(
            customWidget: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(
                  currentIndex == 2 ? FFIcons.kbookReader : FFIcons.kbookReader,
                  color: currentIndex == 2
                      ? FlutterFlowTheme.of(context).tertiary
                      : FlutterFlowTheme.of(context).iconGray,
                  size: 24.0,
                ),
                Text(
                  'Profile',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: currentIndex == 2
                        ? FlutterFlowTheme.of(context).tertiary
                        : FlutterFlowTheme.of(context).iconGray,
                    fontSize: 11.0,
                  ),
                ),
              ],
            ),
          ),
          FloatingNavbarItem(
            customWidget: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(
                  FFIcons.kfolders1,
                  color: currentIndex == 3
                      ? FlutterFlowTheme.of(context).tertiary
                      : FlutterFlowTheme.of(context).iconGray,
                  size: 24.0,
                ),
                Text(
                  'Hyperbooks',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: currentIndex == 3
                        ? FlutterFlowTheme.of(context).tertiary
                        : FlutterFlowTheme.of(context).iconGray,
                    fontSize: 11.0,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
/*
TODO
* sort out headings to make sure title is shown
* correct buttons in editor
* unexpected null on profile page
* remember last login
* version number on login page
* sort out moderator pull down on Hyperbooks page (show blank if all moderators)
* Choosing a moderator should make the page refresh

*




 */
