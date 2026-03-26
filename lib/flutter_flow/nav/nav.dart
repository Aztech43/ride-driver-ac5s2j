import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/auth/base_auth_user_provider.dart';

import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';
import 'package:that_bottom_bar_y134zt/index.dart' as $that_bottom_bar_y134zt;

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

GoRouter createRouter(AppStateNotifier appStateNotifier) {
  $that_bottom_bar_y134zt.initializeRoutes(
    homePageWidgetName: 'that_bottom_bar_y134zt.HomePage',
    homePageWidgetPath: '/homePage',
    page2WidgetName: 'that_bottom_bar_y134zt.page2',
    page2WidgetPath: '/page2',
    page3WidgetName: 'that_bottom_bar_y134zt.page3',
    page3WidgetPath: '/page3',
  );

  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    refreshListenable: appStateNotifier,
    navigatorKey: appNavigatorKey,
    errorBuilder: (context, state) => appStateNotifier.loggedIn
        ? const RouteNotFoundWidget()
        : const LoginStartWidget(),
    routes: [
      FFRoute(
        name: '_initialize',
        path: '/',
        builder: (context, _) =>
            appStateNotifier.loggedIn ? const HomeWidget() : const LoginStartWidget(),
      ),
      FFRoute(
        name: UserLocationPageWidget.routeName,
        path: UserLocationPageWidget.routePath,
        requireAuth: true,
        builder: (context, params) => UserLocationPageWidget(
          rideDetailsReference: params.getParam(
            'rideDetailsReference',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['Orders'],
          ),
        ),
      ),
      FFRoute(
        name: CreateStartWidget.routeName,
        path: CreateStartWidget.routePath,
        builder: (context, params) => const CreateStartWidget(),
      ),
      FFRoute(
        name: LoginStartWidget.routeName,
        path: LoginStartWidget.routePath,
        builder: (context, params) => const LoginStartWidget(),
      ),
      FFRoute(
        name: PhoneValidateWidget.routeName,
        path: PhoneValidateWidget.routePath,
        builder: (context, params) => PhoneValidateWidget(
          username: params.getParam(
            'username',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: VerifyPhoneWidget.routeName,
        path: VerifyPhoneWidget.routePath,
        builder: (context, params) => VerifyPhoneWidget(
          username: params.getParam(
            'username',
            ParamType.String,
          ),
          phoneNumber: params.getParam(
            'phoneNumber',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: Auth3ForgotPasswordWidget.routeName,
        path: Auth3ForgotPasswordWidget.routePath,
        builder: (context, params) => const Auth3ForgotPasswordWidget(),
      ),
      FFRoute(
        name: HomeWidget.routeName,
        path: HomeWidget.routePath,
        requireAuth: true,
        builder: (context, params) => const HomeWidget(),
      ),
      FFRoute(
        name: ProfileSettingsWidget.routeName,
        path: ProfileSettingsWidget.routePath,
        requireAuth: true,
        builder: (context, params) => const ProfileSettingsWidget(),
      ),
      FFRoute(
        name: SettingsWidget.routeName,
        path: SettingsWidget.routePath,
        requireAuth: true,
        builder: (context, params) => const SettingsWidget(),
      ),
      FFRoute(
        name: ProfileEditWidget.routeName,
        path: ProfileEditWidget.routePath,
        requireAuth: true,
        builder: (context, params) => const ProfileEditWidget(),
      ),
      FFRoute(
        name: ProfileCreateWidget.routeName,
        path: ProfileCreateWidget.routePath,
        builder: (context, params) => ProfileCreateWidget(
          userEmail: params.getParam(
            'userEmail',
            ParamType.String,
          ),
          phoneNumber: params.getParam(
            'phoneNumber',
            ParamType.String,
          ),
          idcard: params.getParam(
            'idcard',
            ParamType.String,
          ),
          license: params.getParam(
            'license',
            ParamType.String,
          ),
          insuranceId: params.getParam(
            'insuranceId',
            ParamType.String,
          ),
          vehicleReg: params.getParam(
            'vehicleReg',
            ParamType.String,
          ),
          displayName: params.getParam(
            'displayName',
            ParamType.String,
          ),
          vehiclePhoto: params.getParam(
            'vehiclePhoto',
            ParamType.String,
          ),
          plateNo: params.getParam(
            'plateNo',
            ParamType.String,
          ),
          vehicleSize: params.getParam(
            'vehicleSize',
            ParamType.String,
          ),
          vehicleType: params.getParam(
            'vehicleType',
            ParamType.String,
          ),
          makeModel: params.getParam(
            'makeModel',
            ParamType.String,
          ),
          vehicleYear: params.getParam(
            'vehicleYear',
            ParamType.String,
          ),
          insuranceProvider: params.getParam(
            'insuranceProvider',
            ParamType.String,
          ),
          insurancePolicy: params.getParam(
            'insurancePolicy',
            ParamType.String,
          ),
          insuranceExpiry: params.getParam(
            'insuranceExpiry',
            ParamType.String,
          ),
          displayphoto: params.getParam(
            'displayphoto',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: OrderReceiptWidget.routeName,
        path: OrderReceiptWidget.routePath,
        requireAuth: true,
        builder: (context, params) => OrderReceiptWidget(
          rideRef: params.getParam(
            'rideRef',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['Orders'],
          ),
        ),
      ),
      FFRoute(
        name: OrderHistoryWidget.routeName,
        path: OrderHistoryWidget.routePath,
        requireAuth: true,
        builder: (context, params) => const OrderHistoryWidget(),
      ),
      FFRoute(
        name: MoreOrdersWidget.routeName,
        path: MoreOrdersWidget.routePath,
        requireAuth: true,
        builder: (context, params) => const MoreOrdersWidget(),
      ),
      FFRoute(
        name: AccountTypeScreenWidget.routeName,
        path: AccountTypeScreenWidget.routePath,
        builder: (context, params) => AccountTypeScreenWidget(
          displayname: params.getParam(
            'displayname',
            ParamType.String,
          ),
          email: params.getParam(
            'email',
            ParamType.String,
          ),
          phone: params.getParam(
            'phone',
            ParamType.String,
          ),
          photo: params.getParam(
            'photo',
            ParamType.String,
          ),
          licenseID: params.getParam(
            'licenseID',
            ParamType.String,
          ),
          attachment: params.getParam(
            'attachment',
            ParamType.String,
          ),
          prefMode: params.getParam(
            'prefMode',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: ProfileScreenWidget.routeName,
        path: ProfileScreenWidget.routePath,
        requireAuth: true,
        builder: (context, params) => const ProfileScreenWidget(),
      ),
      FFRoute(
        name: SupportPageWidget.routeName,
        path: SupportPageWidget.routePath,
        requireAuth: true,
        builder: (context, params) => const SupportPageWidget(),
      ),
      FFRoute(
        name: PaymentScreenWidget.routeName,
        path: PaymentScreenWidget.routePath,
        requireAuth: true,
        builder: (context, params) => const PaymentScreenWidget(),
      ),
      FFRoute(
        name: SignUpVerifyWidget.routeName,
        path: SignUpVerifyWidget.routePath,
        builder: (context, params) => const SignUpVerifyWidget(),
      ),
      FFRoute(
        name: AddBusinessScreenWidget.routeName,
        path: AddBusinessScreenWidget.routePath,
        requireAuth: true,
        builder: (context, params) => const AddBusinessScreenWidget(),
      ),
      FFRoute(
        name: TermsScreenWidget.routeName,
        path: TermsScreenWidget.routePath,
        builder: (context, params) => const TermsScreenWidget(),
      ),
      FFRoute(
        name: GatepassWidget.routeName,
        path: GatepassWidget.routePath,
        requireAuth: true,
        builder: (context, params) => const GatepassWidget(),
      ),
      FFRoute(
        name: GatePassRequestWidget.routeName,
        path: GatePassRequestWidget.routePath,
        requireAuth: true,
        builder: (context, params) => const GatePassRequestWidget(),
      ),
      FFRoute(
        name: VehicleAddWidget.routeName,
        path: VehicleAddWidget.routePath,
        builder: (context, params) => VehicleAddWidget(
          truckRef: params.getParam(
            'truckRef',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['Trucks'],
          ),
          editMode: params.getParam(
            'editMode',
            ParamType.bool,
          ),
          email: params.getParam(
            'email',
            ParamType.String,
          ),
          phoneNumber: params.getParam(
            'phoneNumber',
            ParamType.String,
          ),
          displayName: params.getParam(
            'displayName',
            ParamType.String,
          ),
          displayphoto: params.getParam(
            'displayphoto',
            ParamType.String,
          ),
        ),
      ),
      FFRoute(
        name: DocUploadWidget.routeName,
        path: DocUploadWidget.routePath,
        requireAuth: true,
        builder: (context, params) => DocUploadWidget(
          editMode: params.getParam(
            'editMode',
            ParamType.bool,
          ),
          phoneNumber: params.getParam(
            'phoneNumber',
            ParamType.String,
          ),
          email: params.getParam(
            'email',
            ParamType.String,
          ),
          displayName: params.getParam(
            'displayName',
            ParamType.String,
          ),
          displayphoto: params.getParam(
            'displayphoto',
            ParamType.String,
          ),
          docref: params.getParam(
            'docref',
            ParamType.DocumentReference,
            isList: false,
            collectionNamePath: ['users', 'DriverData'],
          ),
        ),
      ),
      FFRoute(
        name: $that_bottom_bar_y134zt.HomePageWidget.routeName,
        path: $that_bottom_bar_y134zt.HomePageWidget.routePath,
        builder: (context, params) => const $that_bottom_bar_y134zt.HomePageWidget(),
      ),
      FFRoute(
        name: $that_bottom_bar_y134zt.Page2Widget.routeName,
        path: $that_bottom_bar_y134zt.Page2Widget.routePath,
        builder: (context, params) => const $that_bottom_bar_y134zt.Page2Widget(),
      ),
      FFRoute(
        name: $that_bottom_bar_y134zt.Page3Widget.routeName,
        path: $that_bottom_bar_y134zt.Page3Widget.routePath,
        builder: (context, params) => const $that_bottom_bar_y134zt.Page3Widget(),
      )
    ].map((r) => r.toRoute(appStateNotifier)).toList(),
  );
}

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
  TransitionInfo get transitionInfo {
    final possibleKeys = [
      '__transition_info__',
      '__transition_info__that_bottom_bar_y134zt'
    ];
    for (final key in possibleKeys) {
      if (extraMap.containsKey(key)) {
        return extraMap[key] as TransitionInfo;
      }
    }
    return TransitionInfo.appDefault();
  }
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
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/loginStart';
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
                    'assets/images/eFS7qKfR49by_1242_2688_(2).png',
                    fit: BoxFit.cover,
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  name: state.name,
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
              : MaterialPage(
                  key: state.pageKey, name: state.name, child: child);
        },
        routes: routes,
      );
}

/// Shown for unknown routes when the user is logged in.
class RouteNotFoundWidget extends StatelessWidget {
  const RouteNotFoundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = FFLocalizations.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  loc.getText('qaf_route_missing_title'),
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12.0),
                Text(
                  loc.getText('qaf_route_missing_desc'),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24.0),
                FilledButton(
                  onPressed: () =>
                      context.goNamed(HomeWidget.routeName),
                  child: Text(loc.getText('qaf_route_missing_btn')),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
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

  static TransitionInfo appDefault() => const TransitionInfo(hasTransition: false);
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
