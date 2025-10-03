import 'package:actions/actions.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class ActivitiesScreenWrapper extends StatelessWidget {
  const ActivitiesScreenWrapper({
    required this.categoryId,
    required this.categoryName,
    this.module = const ActivitiesDiModule(),
    super.key,
  });
  final ActivitiesDiModule module;
  final int categoryId;
  final String categoryName;
  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<GetActivitiesBloc>(
        create: (context) => module.get<GetActivitiesBloc>(),
        builder: (_, bloc) {
          return BlocProvider<GetActivitiesBloc>(
            create: (_) => bloc,
            child: ActivitiesScreen(
              categoryId: categoryId,
              categoryName: categoryName,
              router: ActivitiesRouterImpl(),
            ),
          );
        },
      ),
    );
  }
}
