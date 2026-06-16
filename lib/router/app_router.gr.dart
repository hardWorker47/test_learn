// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [GreetingScreen]
class GreetingRoute extends PageRouteInfo<GreetingRouteArgs> {
  GreetingRoute({Key? key, List<PageRouteInfo>? children})
    : super(
        GreetingRoute.name,
        args: GreetingRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'GreetingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<GreetingRouteArgs>(
        orElse: () => const GreetingRouteArgs(),
      );
      return GreetingScreen(key: args.key);
    },
  );
}

class GreetingRouteArgs {
  const GreetingRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'GreetingRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GreetingRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [NameInputScreen]
class NameInputRoute extends PageRouteInfo<NameInputRouteArgs> {
  NameInputRoute({Key? key, List<PageRouteInfo>? children})
    : super(
        NameInputRoute.name,
        args: NameInputRouteArgs(key: key),
        initialChildren: children,
      );

  static const String name = 'NameInputRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<NameInputRouteArgs>(
        orElse: () => const NameInputRouteArgs(),
      );
      return NameInputScreen(key: args.key);
    },
  );
}

class NameInputRouteArgs {
  const NameInputRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'NameInputRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! NameInputRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}
