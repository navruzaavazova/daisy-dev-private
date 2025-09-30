import 'package:actions/actions.dart';
import 'package:auto_route/auto_route.dart';
import 'package:common_base/common_base.dart';
import 'package:flutter/material.dart';
import 'package:navigation/navigation.dart';

@RoutePage()
class AddEventScreenWrapper extends StatelessWidget {
  const AddEventScreenWrapper({
    required this.isEdit,
    required this.categoryId,
    this.eventId,
    this.module = const EventsDiModule(),
    super.key,
  });
  final bool isEdit;
  final int categoryId;
  final EventsDiModule module;
  final int? eventId;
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
              isEdit: isEdit,
              eventId: eventId,
              router: AddEventRouterImpl(),
            ),
          );
        },
      ),
    );
  }
}
