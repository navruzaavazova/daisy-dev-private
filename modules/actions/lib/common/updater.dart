import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';

/// Wraps a screen and calls [onResume] whenever it becomes visible again —
/// either after a route pushed on top of it is popped (e.g. returning from a
/// task-creation flow) or when its tab is re-selected. Use it to refresh data
/// that may have changed while the user was away.
///
/// Requires an [AutoRouteObserver] to be registered on the router (see the
/// `AutoRouterDelegate(navigatorObservers: ...)` setup in the app root).
class Updater extends StatefulWidget {
  const Updater({
    super.key,
    required this.onResume,
    required this.child,
  });

  /// Called each time the wrapped screen is revealed again. Not called on the
  /// initial build (do first-load work in the screen's own initState).
  final VoidCallback onResume;
  final Widget child;

  @override
  State<Updater> createState() => _UpdaterState();
}

class _UpdaterState extends State<Updater>
    with AutoRouteAwareStateMixin<Updater> {
  @override
  void didPopNext() => widget.onResume();

  @override
  void didChangeTabRoute(TabPageRoute previousRoute) => widget.onResume();

  @override
  Widget build(BuildContext context) => widget.child;
}
