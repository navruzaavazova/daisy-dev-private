import 'package:actions/actions.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class AddEventScreenWrapper extends StatelessWidget {
  const AddEventScreenWrapper({
    required this.categoryId,

    this.module = const EventsDiModule(),
    super.key,
  });

  final int categoryId;
  final EventsDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: BlocDisposer<CreateEventBloc>(
        create: (context) => module.get<CreateEventBloc>(),
        builder: (_, bloc) {
          return BlocProvider<CreateEventBloc>(
            create: (_) => bloc,
            child: AddEventScreen(
              categoryId: categoryId,

              router: AddEventRouterImpl(),
            ),
          );
        },
      ),
    );
  }
}
