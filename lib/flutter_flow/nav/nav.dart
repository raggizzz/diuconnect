import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '/auth/base_auth_user_provider.dart';
import '/pages/onboarding/onboarding_widget.dart';

import '/index.dart';
import '/flutter_flow/flutter_flow_util.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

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

  // Prefer showing the app immediately instead of blocking routing on splash.
  bool get loading => false;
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

/// Returns true if the user has already completed onboarding.
/// Checked synchronously via a cached value set during bootstrap.
bool _onboardingComplete = false;

Future<void> initOnboardingFlag() async {
  final prefs = await SharedPreferences.getInstance();
  final hasCompleted = prefs.getBool(kOnboardingCompleteKey) ?? false;
  final storedVersion = prefs.getInt(kOnboardingVersionKey) ?? 0;
  final hasOnboardingData =
      (prefs.getString(kOnboardingDataKey) ?? '').trim().isNotEmpty;
  _onboardingComplete = hasCompleted &&
      storedVersion >= kOnboardingFlowVersion &&
      hasOnboardingData;
}

void setOnboardingCompleteState(bool value) {
  _onboardingComplete = value;
}

Widget _initialWidget(AppStateNotifier appStateNotifier) {
  if (!_onboardingComplete) return const OnboardingWidget();
  return appStateNotifier.loggedIn
      ? const CMainWidget()
      : const BHomepageWidget();
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: false,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => appStateNotifier.loggedIn
          ? const CMainWidget()
          : const BHomepageWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => _initialWidget(appStateNotifier),
        ),
        FFRoute(
          name: 'onboarding',
          path: '/onboarding',
          builder: (context, _) => const OnboardingWidget(),
        ),
        FFRoute(
          name: 'z_side_support',
          path: '/zSideSupport',
          builder: (context, params) => const ZSideSupportWidget(),
        ),
        FFRoute(
          name: 'z-side_projeto',
          path: '/zSideProjeto',
          builder: (context, params) => const ZSideProjetoWidget(),
        ),
        FFRoute(
          name: 'z-side_savedItems',
          path: '/zSideSavedItems',
          builder: (context, params) => const ZSideSavedItemsWidget(),
        ),
        FFRoute(
          name: 'z-side_saibaMais',
          path: '/zSideSaibaMais',
          builder: (context, params) => const ZSideSaibaMaisWidget(),
        ),
        FFRoute(
          name: 'a_acesso_adm',
          path: '/aAcessoAdm',
          builder: (context, params) => const AAcessoAdmWidget(),
        ),
        FFRoute(
          name: 'c_main',
          path: '/cMain',
          builder: (context, params) => const CMainWidget(),
        ),
        FFRoute(
          name: 'debug_home_check',
          path: '/debugHomeCheck',
          builder: (context, params) => const CMainWidget(),
        ),
        FFRoute(
          name: 'b_homepage',
          path: '/bHomepage',
          builder: (context, params) => const BHomepageWidget(),
        ),
        FFRoute(
          name: 'b_change_password',
          path: '/bChangePassword',
          builder: (context, params) => const BChangePasswordWidget(),
        ),
        FFRoute(
          name: 'b_homepageCredencials',
          path: '/bHomepageCredencials',
          builder: (context, params) => const BHomepageCredencialsWidget(),
        ),
        FFRoute(
          name: 'd_aba_info',
          path: '/dAbaInfo',
          builder: (context, params) => DAbaInfoWidget(
            dataReceive: params.getParam(
              'dataReceive',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['post_content'],
            ),
          ),
        ),
        FFRoute(
          name: 'a_adm_main',
          path: '/aAdmMain',
          builder: (context, params) => const AAdmMainWidget(),
        ),
        FFRoute(
          name: 'a_adm_edit_page',
          path: '/aAdmEditPage',
          builder: (context, params) => AAdmEditPageWidget(
            dataReceive: params.getParam(
              'dataReceive',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['post_content'],
            ),
          ),
        ),
        FFRoute(
          name: 'z-side_notific',
          path: '/zSideNotific',
          builder: (context, params) => const ZSideNotificWidget(),
        ),
        FFRoute(
          name: 'z-side_sintomas',
          path: '/zSideSintomas',
          builder: (context, params) => const ZSideSintomasWidget(),
        ),
        FFRoute(
          name: 'z-side_exames',
          path: '/zSideExames',
          builder: (context, params) => const ZSideExamesWidget(),
        ),
        FFRoute(
          name: 'z-side_support_howToSave',
          path: '/zSideSupportHowToSave',
          builder: (context, params) => const ZSideSupportHowToSaveWidget(),
        ),
        FFRoute(
          name: 'z-side_support_whyAccount',
          path: '/zSideSupportWhyAccount',
          builder: (context, params) => const ZSideSupportWhyAccountWidget(),
        ),
        FFRoute(
          name: 'z-side_support_sharedData',
          path: '/zSideSupportSharedData',
          builder: (context, params) => const ZSideSupportSharedDataWidget(),
        ),
        FFRoute(
          name: 'e_inicial_config',
          path: '/eInicialConfig',
          builder: (context, params) => const EInicialConfigWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
      observers: [routeObserver],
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
    ..addAll(uri.queryParameters)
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
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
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
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
  }) {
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
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
    );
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
          if (!_onboardingComplete && state.matchedLocation != '/onboarding') {
            return '/onboarding';
          }

          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/bHomepage';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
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
                    'assets/images/the_entrance.png',
                    fit: BoxFit.cover,
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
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

  static TransitionInfo appDefault() =>
      const TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
