import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import '../flutter_flow_theme.dart';
import '/backend/backend.dart';

import '../../auth/base_auth_user_provider.dart';
import '../../backend/push_notifications/push_notifications_handler.dart'
    show PushNotificationsHandler;
import '../../index.dart';
import '../../main.dart';
import '../lat_lng.dart';
import '../place.dart';
import 'serialization_util.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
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
    final shouldUpdate =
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
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? NavBarPage() : IntroductionWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? NavBarPage() : IntroductionWidget(),
          routes: [
            FFRoute(
              name: 'createAccount',
              path: 'createAccount',
              builder: (context, params) => CreateAccountWidget(),
            ),
            FFRoute(
              name: 'login',
              path: 'login',
              builder: (context, params) => params.isEmpty
                  ? NavBarPage(initialPage: 'login')
                  : LoginWidget(),
            ),
            FFRoute(
              name: 'editProfile',
              path: 'editProfile',
              builder: (context, params) => EditProfileWidget(),
            ),
            FFRoute(
              name: 'profilePage',
              path: 'profilePage',
              builder: (context, params) => params.isEmpty
                  ? NavBarPage(initialPage: 'profilePage')
                  : ProfilePageWidget(),
            ),
            FFRoute(
              name: 'changePassword',
              path: 'changePassword',
              builder: (context, params) => ChangePasswordWidget(),
            ),
            FFRoute(
              name: 'registerPage',
              path: 'registerPage',
              builder: (context, params) => RegisterPageWidget(),
            ),
            FFRoute(
              name: 'phoneSignIn',
              path: 'phoneSignIn',
              builder: (context, params) => PhoneSignInWidget(),
            ),
            FFRoute(
              name: 'verifyPhone',
              path: 'verifyPhone',
              builder: (context, params) => VerifyPhoneWidget(),
            ),
            FFRoute(
              name: 'chapterEdit',
              path: 'chapterEdit',
              builder: (context, params) => ChapterEditWidget(
                chapter: params.getParam(
                    'chapter',
                    ParamType.DocumentReference,
                    false,
                    ['hyperbooks', 'chapters']) as DocumentReference<Object?>?,
                title: params.getParam('title', ParamType.String) as String?,
                body: params.getParam('body', ParamType.String) as String?,
                hyperbook: params.getParam(
                    'hyperbook',
                    ParamType.DocumentReference,
                    false,
                    ['hyperbooks']) as DocumentReference<Object?>?,
                user: params.getParam(
                        'user', ParamType.DocumentReference, false, ['users'])
                    as DocumentReference<Object?>?,
              ),
            ),
            FFRoute(
              name: 'settings',
              path: 'settings',
              builder: (context, params) => SettingsWidget(),
            ),
            FFRoute(
              name: 'map_display',
              path: 'mapDisplay',
              builder: (context, params) => NavBarPage(
                initialPage: '',
                page: MapDisplayWidget(
                  hyperbook: params.getParam(
                      'hyperbook',
                      ParamType.DocumentReference,
                      false,
                      ['hyperbooks']) as DocumentReference<Object?>?,
                  hyperbookTitle: params.getParam(
                      'hyperbookTitle', ParamType.String) as String?,
                  moderator: params.getParam(
                      'moderator',
                      ParamType.DocumentReference,
                      false,
                      ['users']) as DocumentReference<Object?>?,
                ),
              ),
            ),
            FFRoute(
              name: 'hyperbook_edit',
              path: 'hyperbookEdit',
              builder: (context, params) => HyperbookEditWidget(
                hyperbook: params.getParam(
                    'hyperbook',
                    ParamType.DocumentReference,
                    false,
                    ['hyperbooks']) as DocumentReference<Object?>?,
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
                    ['hyperbooks', 'chapters']) as DocumentReference<Object?>?,
                collaboratorPriviledges: params.getParam(
                    'collaboratorPriviledges', ParamType.String) as String,
                moderator: params.getParam(
                    'moderator',
                    ParamType.DocumentReference,
                    false,
                    ['users']) as DocumentReference<Object?>?,
              ),
            ),
            FFRoute(
              name: 'tutorial',
              path: 'tutorial',
              builder: (context, params) => NavBarPage(
                initialPage: '',
                page: TutorialWidget(),
              ),
            ),
            FFRoute(
              name: 'chapterRead',
              path: 'chapterRead',
              builder: (context, params) => ChapterReadWidget(
                chapter: params.getParam(
                    'chapter',
                    ParamType.DocumentReference,
                    false,
                    ['hyperbooks', 'chapters']) as DocumentReference<Object?>?,
                title: params.getParam('title', ParamType.String) as String,
                body: params.getParam('body', ParamType.String) as String,
                hyperbookTitle: params.getParam(
                    'hyperbookTitle', ParamType.String) as String,
                hyperbook: params.getParam(
                    'hyperbook',
                    ParamType.DocumentReference,
                    false,
                    ['hyperbooks']) as DocumentReference<Object?>?,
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
                    ['users', 'readReferences']) as DocumentReference<Object?>?,
              ),
            ),
            FFRoute(
              name: 'chapter_display',
              path: 'chapterDisplay',
              builder: (context, params) => ChapterDisplayWidget(
                hyperbook: params.getParam(
                    'hyperbook',
                    ParamType.DocumentReference,
                    false,
                    ['hyperbooks']) as DocumentReference<Object?>?,
                hyperbookTitle: params.getParam(
                    'hyperbookTitle', ParamType.String) as String,
              ),
            ),
            FFRoute(
              name: 'introduction',
              path: 'introduction',
              builder: (context, params) => params.isEmpty
                  ? NavBarPage(initialPage: 'introduction')
                  : NavBarPage(
                      initialPage: 'introduction',
                      page: IntroductionWidget(),
                    ),
            ),
            FFRoute(
              name: 'backup_hyperbook',
              path: 'backupHyperbook',
              builder: (context, params) => BackupHyperbookWidget(
                hyperbook: params.getParam(
                    'hyperbook',
                    ParamType.DocumentReference,
                    false,
                    ['hyperbooks']) as DocumentReference<Object?>?,
                hyperbookTitle: params.getParam(
                    'hyperbookTitle', ParamType.String) as String,
              ),
            ),
            FFRoute(
              name: 'hyperbook_display',
              path: 'hyperbookDisplay',
              builder: (context, params) => params.isEmpty
                  ? NavBarPage(initialPage: 'hyperbook_display')
                  : HyperbookDisplayWidget(),
            )
          ].map((r) => r.toRoute(appStateNotifier)).toList(),
        ),
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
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
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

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
          (param) async {
            final doc = await asyncParams[param.key]!(param.value as String)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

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
    this.asyncParams = const {},
    this.routes = const [],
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
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.location);
            return '/introduction';
          }
          return null;
        },
        pageBuilder: (context, state) {
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: Colors.transparent,
                  child: Image.asset(
                    'assets/images/hyperbook1.png',
                    fit: BoxFit.fitWidth,
                  ),
                )
              : PushNotificationsHandler(child: page);

          final transitionInfo = state.transitionInfo;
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

  static TransitionInfo appDefault() => TransitionInfo(
        hasTransition: true,
        transitionType: PageTransitionType.fade,
        duration: Duration(milliseconds: 300),
      );
}
