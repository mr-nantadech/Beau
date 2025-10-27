import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/backend/schema/structs/index.dart';

import '/backend/supabase/supabase.dart';

import '/auth/base_auth_user_provider.dart';

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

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

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? HomePageWidget() : LoginScreenWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => appStateNotifier.loggedIn
              ? HomePageWidget()
              : LoginScreenWidget(),
        ),
        FFRoute(
          name: HomePageWidget.routeName,
          path: HomePageWidget.routePath,
          builder: (context, params) => HomePageWidget(),
        ),
        FFRoute(
          name: GangnamWidget.routeName,
          path: GangnamWidget.routePath,
          builder: (context, params) => GangnamWidget(
            gangnam: params.getParam<ShopProfileRow>(
              'gangnam',
              ParamType.SupabaseRow,
            ),
            promotion: params.getParam<PromotionsRow>(
              'promotion',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: GangnamPromotion01Widget.routeName,
          path: GangnamPromotion01Widget.routePath,
          builder: (context, params) => GangnamPromotion01Widget(
            product: params.getParam<PromotionsRow>(
              'product',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: GangnamPromotion02Widget.routeName,
          path: GangnamPromotion02Widget.routePath,
          builder: (context, params) => GangnamPromotion02Widget(
            product: params.getParam<PromotionsRow>(
              'product',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: SoyeonWidget.routeName,
          path: SoyeonWidget.routePath,
          builder: (context, params) => SoyeonWidget(
            soyeon: params.getParam<ShopProfileRow>(
              'soyeon',
              ParamType.SupabaseRow,
            ),
            promotion: params.getParam<PromotionsRow>(
              'promotion',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: SoyeonPromotion02Widget.routeName,
          path: SoyeonPromotion02Widget.routePath,
          builder: (context, params) => SoyeonPromotion02Widget(
            product: params.getParam<PromotionsRow>(
              'product',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: SoyeonPromotion01Widget.routeName,
          path: SoyeonPromotion01Widget.routePath,
          builder: (context, params) => SoyeonPromotion01Widget(
            product: params.getParam<PromotionsRow>(
              'product',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: TheKliniqueWidget.routeName,
          path: TheKliniqueWidget.routePath,
          builder: (context, params) => TheKliniqueWidget(
            theKlinique: params.getParam<ShopProfileRow>(
              'theKlinique',
              ParamType.SupabaseRow,
            ),
            promotion: params.getParam<PromotionsRow>(
              'promotion',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: KliniquePromotion01Widget.routeName,
          path: KliniquePromotion01Widget.routePath,
          builder: (context, params) => KliniquePromotion01Widget(
            product: params.getParam<PromotionsRow>(
              'product',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: KliniquePromotion02Widget.routeName,
          path: KliniquePromotion02Widget.routePath,
          builder: (context, params) => KliniquePromotion02Widget(
            product: params.getParam<PromotionsRow>(
              'product',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: AcneWidget.routeName,
          path: AcneWidget.routePath,
          builder: (context, params) => AcneWidget(),
        ),
        FFRoute(
          name: BotoxWidget.routeName,
          path: BotoxWidget.routePath,
          builder: (context, params) => BotoxWidget(),
        ),
        FFRoute(
          name: FillerWidget.routeName,
          path: FillerWidget.routePath,
          builder: (context, params) => FillerWidget(),
        ),
        FFRoute(
          name: HifuWidget.routeName,
          path: HifuWidget.routePath,
          builder: (context, params) => HifuWidget(),
        ),
        FFRoute(
          name: LaserWidget.routeName,
          path: LaserWidget.routePath,
          builder: (context, params) => LaserWidget(),
        ),
        FFRoute(
          name: MesofatWidget.routeName,
          path: MesofatWidget.routePath,
          builder: (context, params) => MesofatWidget(),
        ),
        FFRoute(
          name: PromoDetailWidget.routeName,
          path: PromoDetailWidget.routePath,
          builder: (context, params) => PromoDetailWidget(),
        ),
        FFRoute(
          name: RejuranWidget.routeName,
          path: RejuranWidget.routePath,
          builder: (context, params) => RejuranWidget(),
        ),
        FFRoute(
          name: ThermageWidget.routeName,
          path: ThermageWidget.routePath,
          builder: (context, params) => ThermageWidget(),
        ),
        FFRoute(
          name: UltheraWidget.routeName,
          path: UltheraWidget.routePath,
          builder: (context, params) => UltheraWidget(),
        ),
        FFRoute(
          name: VitaminDripWidget.routeName,
          path: VitaminDripWidget.routePath,
          builder: (context, params) => VitaminDripWidget(),
        ),
        FFRoute(
          name: ChoiceWidget.routeName,
          path: ChoiceWidget.routePath,
          builder: (context, params) => ChoiceWidget(),
        ),
        FFRoute(
          name: ProfileWidget.routeName,
          path: ProfileWidget.routePath,
          builder: (context, params) => ProfileWidget(),
        ),
        FFRoute(
          name: MyProfileScreenWidget.routeName,
          path: MyProfileScreenWidget.routePath,
          builder: (context, params) => MyProfileScreenWidget(),
        ),
        FFRoute(
          name: AlistClinicWidget.routeName,
          path: AlistClinicWidget.routePath,
          builder: (context, params) => AlistClinicWidget(
            alistclinic: params.getParam<ShopProfileRow>(
              'alistclinic',
              ParamType.SupabaseRow,
            ),
            promotion: params.getParam<PromotionsRow>(
              'promotion',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: AlistPromotion01Widget.routeName,
          path: AlistPromotion01Widget.routePath,
          builder: (context, params) => AlistPromotion01Widget(
            product: params.getParam<PromotionsRow>(
              'product',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: BookingWidget.routeName,
          path: BookingWidget.routePath,
          builder: (context, params) => BookingWidget(
            promo: params.getParam<PromotionsRow>(
              'promo',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: ApexclinicWidget.routeName,
          path: ApexclinicWidget.routePath,
          builder: (context, params) => ApexclinicWidget(
            promotion: params.getParam<PromotionsRow>(
              'promotion',
              ParamType.SupabaseRow,
            ),
            apexclinic: params.getParam<ShopProfileRow>(
              'apexclinic',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: Apexclinic01Widget.routeName,
          path: Apexclinic01Widget.routePath,
          builder: (context, params) => Apexclinic01Widget(
            product: params.getParam<PromotionsRow>(
              'product',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: AttitudePromotion01Widget.routeName,
          path: AttitudePromotion01Widget.routePath,
          builder: (context, params) => AttitudePromotion01Widget(
            product: params.getParam<PromotionsRow>(
              'product',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: SeraClinicPromotion01Widget.routeName,
          path: SeraClinicPromotion01Widget.routePath,
          builder: (context, params) => SeraClinicPromotion01Widget(
            product: params.getParam<PromotionsRow>(
              'product',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: DrBoClinicPromotion01Widget.routeName,
          path: DrBoClinicPromotion01Widget.routePath,
          builder: (context, params) => DrBoClinicPromotion01Widget(
            product: params.getParam<PromotionsRow>(
              'product',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: CalenderWidget.routeName,
          path: CalenderWidget.routePath,
          builder: (context, params) => CalenderWidget(),
        ),
        FFRoute(
          name: Gangnam1Widget.routeName,
          path: Gangnam1Widget.routePath,
          builder: (context, params) => Gangnam1Widget(
            gangnam: params.getParam<ShopProfileRow>(
              'gangnam',
              ParamType.SupabaseRow,
            ),
            promotion: params.getParam<PromotionsRow>(
              'promotion',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: SoyeonClinic1Widget.routeName,
          path: SoyeonClinic1Widget.routePath,
          builder: (context, params) => SoyeonClinic1Widget(
            gangnam: params.getParam<ShopProfileRow>(
              'gangnam',
              ParamType.SupabaseRow,
            ),
            promotion: params.getParam<PromotionsRow>(
              'promotion',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: Attitude1Widget.routeName,
          path: Attitude1Widget.routePath,
          builder: (context, params) => Attitude1Widget(
            gangnam: params.getParam<ShopProfileRow>(
              'gangnam',
              ParamType.SupabaseRow,
            ),
            promotion: params.getParam<PromotionsRow>(
              'promotion',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: PEXClinicWidget.routeName,
          path: PEXClinicWidget.routePath,
          builder: (context, params) => PEXClinicWidget(
            gangnam: params.getParam<ShopProfileRow>(
              'gangnam',
              ParamType.SupabaseRow,
            ),
            promotion: params.getParam<PromotionsRow>(
              'promotion',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: TheKlinique1Widget.routeName,
          path: TheKlinique1Widget.routePath,
          builder: (context, params) => TheKlinique1Widget(
            gangnam: params.getParam<ShopProfileRow>(
              'gangnam',
              ParamType.SupabaseRow,
            ),
            promotion: params.getParam<PromotionsRow>(
              'promotion',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: SeraClinic1Widget.routeName,
          path: SeraClinic1Widget.routePath,
          builder: (context, params) => SeraClinic1Widget(
            gangnam: params.getParam<ShopProfileRow>(
              'gangnam',
              ParamType.SupabaseRow,
            ),
            promotion: params.getParam<PromotionsRow>(
              'promotion',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: DrBoClinic1Widget.routeName,
          path: DrBoClinic1Widget.routePath,
          builder: (context, params) => DrBoClinic1Widget(
            gangnam: params.getParam<ShopProfileRow>(
              'gangnam',
              ParamType.SupabaseRow,
            ),
            promotion: params.getParam<PromotionsRow>(
              'promotion',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: AlistClinic1Widget.routeName,
          path: AlistClinic1Widget.routePath,
          builder: (context, params) => AlistClinic1Widget(
            gangnam: params.getParam<ShopProfileRow>(
              'gangnam',
              ParamType.SupabaseRow,
            ),
            promotion: params.getParam<PromotionsRow>(
              'promotion',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: SoyeonPromotion01CopyWidget.routeName,
          path: SoyeonPromotion01CopyWidget.routePath,
          builder: (context, params) => SoyeonPromotion01CopyWidget(
            product: params.getParam<PromotionsRow>(
              'product',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: CarttWidget.routeName,
          path: CarttWidget.routePath,
          builder: (context, params) => CarttWidget(),
        ),
        FFRoute(
          name: CategoriesWidget.routeName,
          path: CategoriesWidget.routePath,
          builder: (context, params) => CategoriesWidget(),
        ),
        FFRoute(
          name: CategoriesCopyWidget.routeName,
          path: CategoriesCopyWidget.routePath,
          builder: (context, params) => CategoriesCopyWidget(),
        ),
        FFRoute(
          name: LoginScreenWidget.routeName,
          path: LoginScreenWidget.routePath,
          builder: (context, params) => LoginScreenWidget(),
        ),
        FFRoute(
          name: CartPageWidget.routeName,
          path: CartPageWidget.routePath,
          builder: (context, params) => CartPageWidget(
            product: params.getParam<PromotionsRow>(
              'product',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: Booking2Widget.routeName,
          path: Booking2Widget.routePath,
          builder: (context, params) => Booking2Widget(
            product: params.getParam<PromotionsRow>(
              'product',
              ParamType.SupabaseRow,
            ),
          ),
        ),
        FFRoute(
          name: BookingDetailsWidget.routeName,
          path: BookingDetailsWidget.routePath,
          builder: (context, params) => BookingDetailsWidget(
            product: params.getParam<PromotionsRow>(
              'product',
              ParamType.SupabaseRow,
            ),
          ),
        )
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
    StructBuilder<T>? structBuilder,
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
      structBuilder: structBuilder,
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
            return '/loginScreen';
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
              ? Center(
                  child: SizedBox(
                    width: 50.0,
                    height: 50.0,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        FlutterFlowTheme.of(context).primary,
                      ),
                    ),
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

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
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
