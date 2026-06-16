import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';

import '../features/greeting/view/greeting_screen.dart';
import '../features/name_input/view/name_input_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: NameInputRoute.page, initial: true),
    AutoRoute(page: GreetingRoute.page),
  ];
}
