import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';

import '/backend/backend.dart';
import '../../auth/base_auth_user_provider.dart';
import '../../backend/push_notifications/push_notifications_handler.dart'
    show PushNotificationsHandler;
import '../../index.dart';
import '../../main.dart';
import 'serialization_util.dart';

export 'package:go_router/go_router.dart';

export 'serialization_util.dart';

const String kTransitionInfoKey = '__transition_info__';

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = false/*true*/;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final bool shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    print('(M100)');
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(

      initialLocation: '/mapDisplay',//'/',
  /*onException: (_, GoRouterState state, GoRouter router) {
    print('(N20)');
    print(state.error);
    print(router.configuration.routes);
    print('(N20)');
  },*/
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      errorBuilder: (BuildContext context, GoRouterState state) {
        print('(N21.1)');
        print(state.path);
        print(state.uri);
        print('(N21.2)');
          return appStateNotifier.loggedIn ? const NavBarPage() : const IntroductionWidget();},
      routes: <FFRoute>[
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (BuildContext context, _) =>
              appStateNotifier.loggedIn ? const NavBarPage() : const IntroductionWidget(),
          routes: <FFRoute>[
            FFRoute(
              name: 'createAccount',
              path: 'createAccount',
              builder: (BuildContext context, FFParameters params) => const CreateAccountWidget(),
            ),
            FFRoute(
              name: 'login',
              path: 'login',
              builder: (BuildContext context, FFParameters params) => params.isEmpty
                  ? const NavBarPage(initialPage: 'login')
                  : const LoginWidget(),
            ),
            FFRoute(
              name: 'editProfile',
              path: 'editProfile',
              builder: (BuildContext context, FFParameters params) => const EditProfileWidget(),
            ),
            FFRoute(
              name: 'profilePage',
              path: 'profilePage',
              builder: (BuildContext context, FFParameters params) => params.isEmpty
                  ? const NavBarPage(initialPage: 'profilePage')
                  : const ProfilePageWidget(),
            ),
            FFRoute(
              name: 'changePassword',
              path: 'changePassword',
              builder: (BuildContext context, FFParameters params) => const ChangePasswordWidget(),
            ),
            FFRoute(
              name: 'registerPage',
              path: 'registerPage',
              builder: (BuildContext context, FFParameters params) => const RegisterPageWidget(),
            ),
            FFRoute(
              name: 'phoneSignIn',
              path: 'phoneSignIn',
              builder: (BuildContext context, FFParameters params) => const PhoneSignInWidget(),
            ),
            FFRoute(
              name: 'verifyPhone',
              path: 'verifyPhone',
              builder: (BuildContext context, FFParameters params) => const VerifyPhoneWidget(),
            ),
            FFRoute(
              name: 'chapterEdit',
              path: 'chapterEdit',
              builder: (BuildContext context, FFParameters params) => ChapterEditWidget(
                chapter: params.getParam(
                    'chapter',
                    ParamType.DocumentReference,
                    false,
                    <String>['hyperbooks', 'chapters']) as DocumentReference<Object?>?,
                title: params.getParam('title', ParamType.String) as String?,
                body: params.getParam('body', ParamType.String) as String?,
                hyperbook: params.getParam(
                    'hyperbook',
                    ParamType.DocumentReference,
                    false,
                    <String>['hyperbooks']) as DocumentReference<Object?>?,
                user: params.getParam(
                        'user', ParamType.DocumentReference, false, <String>['users'])
                    as DocumentReference<Object?>?,
              ),
            ),
            FFRoute(
              name: 'settings',
              path: 'settings',
              builder: (BuildContext context, FFParameters params) => const SettingsWidget(),
            ),
            FFRoute(
              name: 'map_display',
              path: 'mapDisplay',
              builder: (BuildContext context, FFParameters params) => NavBarPage(
                initialPage: '',
                page: MapDisplayWidget(
                  hyperbook: params.getParam(
                      'hyperbook',
                      ParamType.DocumentReference,
                      false,
                      <String>['hyperbooks']) as DocumentReference<Object?>?,
                  hyperbookTitle: params.getParam(
                      'hyperbookTitle', ParamType.String) as String?,
                  moderator: params.getParam(
                      'moderator',
                      ParamType.DocumentReference,
                      false,
                      <String>['users']) as DocumentReference<Object?>?,
                ),
              ),
            ),
            FFRoute(
              name: 'hyperbook_edit',
              path: 'hyperbookEdit',
              builder: (BuildContext context, FFParameters params) => HyperbookEditWidget(
                hyperbook: params.getParam(
                    'hyperbook',
                    ParamType.DocumentReference,
                    false,
                    <String>['hyperbooks']) as DocumentReference<Object?>?,
                hyperbookTitle: params.getParam(
                    'hyperbookTitle', ParamType.String) as String,
                hyperbookBlurb: params.getParam(
                    'hyperbookBlurb', ParamType.String) as String,
                hyperbookType:
                    params.getParam('hyperbookType', ParamType.int) as int,
                requresReaderApproval: params.getParam(
                    'requresReaderApproval', ParamType.String) as String,
                requiresWriterApproval: params.getParam(
                    'requiresWriterApproval', ParamType.String) as String,
                visibility:
                    params.getParam('visibility', ParamType.String) as String,
                startChapter: params.getParam(
                    'startChapter',
                    ParamType.DocumentReference,
                    false,
                    <String>['hyperbooks', 'chapters']) as DocumentReference<Object?>?,
                collaboratorPriviledges: params.getParam(
                    'collaboratorPriviledges', ParamType.String) as String,
                moderator: params.getParam(
                    'moderator',
                    ParamType.DocumentReference,
                    false,
                    <String>['users']) as DocumentReference<Object?>?,
              ),
            ),
            FFRoute(
              name: 'tutorial',
              path: 'tutorial',
              builder: (BuildContext context, FFParameters params) => const NavBarPage(
                initialPage: '',
                page: TutorialWidget(),
              ),
            ),
            FFRoute(
              name: 'chapterRead',
              path: 'chapterRead',
              builder: (BuildContext context, FFParameters params) => ChapterReadWidget(
                chapter: params.getParam(
                    'chapter',
                    ParamType.DocumentReference,
                    false,
                    <String>['hyperbooks', 'chapters']) as DocumentReference<Object?>?,
                title: params.getParam('title', ParamType.String) as String,
                body: params.getParam('body', ParamType.String) as String,
                hyperbookTitle: params.getParam(
                    'hyperbookTitle', ParamType.String) as String,
                hyperbook: params.getParam(
                    'hyperbook',
                    ParamType.DocumentReference,
                    false,
                    <String>['hyperbooks']) as DocumentReference<Object?>?,
                chapterState:
                    params.getParam('chapterState', ParamType.int) as int,
                chosenColors: params.getParam<Color>(
                    'chosenColors', ParamType.Color, true) as List<Color>,
                chapterReaderIndex:
                    params.getParam('chapterReaderIndex', ParamType.int) as int,
                readReference: params.getParam(
                    'readReference',
                    ParamType.DocumentReference,
                    false,
                    <String>['users', 'readReferences']) as DocumentReference<Object?>?,
              ),
            ),
            FFRoute(
              name: 'chapter_display',
              path: 'chapterDisplay',
              builder: (BuildContext context, FFParameters params) => ChapterDisplayWidget(
                hyperbook: params.getParam(
                    'hyperbook',
                    ParamType.DocumentReference,
                    false,
                    <String>['hyperbooks']) as DocumentReference<Object?>?,
                hyperbookTitle: params.getParam(
                    'hyperbookTitle', ParamType.String) as String,
              ),
            ),
            FFRoute(
              name: 'introduction',
              path: 'introduction',
              builder: (BuildContext context, FFParameters params) => params.isEmpty
                  ? const NavBarPage(initialPage: 'introduction')
                  : const NavBarPage(
                      initialPage: 'introduction',
                      page: IntroductionWidget(),
                    ),
            ),
            FFRoute(
              name: 'backup_hyperbook',
              path: 'backupHyperbook',
              builder: (BuildContext context, FFParameters params) => BackupHyperbookWidget(
                hyperbook: params.getParam(
                    'hyperbook',
                    ParamType.DocumentReference,
                    false,
                    <String>['hyperbooks']) as DocumentReference<Object?>?,
                hyperbookTitle: params.getParam(
                    'hyperbookTitle', ParamType.String) as String,
              ),
            ),
            FFRoute(
              name: 'hyperbook_display',
              path: 'hyperbookDisplay',
              builder: (BuildContext context, FFParameters params) => params.isEmpty
                  ? const NavBarPage(initialPage: 'hyperbook_display')
                  : const HyperbookDisplayWidget(),
            )
          ].map((FFRoute r) => r.toRoute(appStateNotifier)).toList(),
        ),
      ].map((FFRoute r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((MapEntry<String, String?> e) => e.value != null)
            .map((MapEntry<String, String?> e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra! as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
   //+ ..addAll(queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const <String, Future Function(String p1)>{}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.extraMap.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (MapEntry<String, dynamic> param) async {
            final doc = await asyncParams[param.key]!(param.value as String)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => <bool>[false]).then((List<bool> v) => v.every((bool e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, [
    bool isList = false,
    List<String>? collectionNamePath,
  ]) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(param, type, isList,
        collectionNamePath: collectionNamePath);
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const <String, Future Function(String p1)>{},
    this.routes = const <GoRoute>[],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (BuildContext context, GoRouterState state) {
          if (appStateNotifier.shouldRedirect) {
            final String redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
     //+       appStateNotifier.setRedirectLocationIfUnset(state.location);
            return '/introduction';
          }
          return null;
        },
        pageBuilder: (BuildContext context, GoRouterState state) {
          final FFParameters ffParams = FFParameters(state, asyncParams);
          final Widget page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (BuildContext context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final Widget child = appStateNotifier.loading
              ? Container(
                  color: Colors.transparent,
                  child: Image.asset(
                    'assets/images/hyperbook1.png',
                    fit: BoxFit.fitWidth,
                  ),
                )
              : PushNotificationsHandler(child: page);

          final TransitionInfo transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder: PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).transitionsBuilder,
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => const TransitionInfo(
        hasTransition: true,
      );
}
