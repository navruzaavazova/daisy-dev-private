import 'package:common_base/common_base.dart';
import 'package:family_relationships/family_relationships.dart';
import 'package:flutter/material.dart';

class InteractionsWrapper extends StatelessWidget {
  const InteractionsWrapper(
      {this.module = const InteractionsDiModule(), super.key});

  final InteractionsDiModule module;

  @override
  Widget build(BuildContext context) {
    return DiScopeWidget(
      module: module,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => GetInteractionsBloc(
              getInteractionUseCase: module.get<GetInteractionUseCase>(),
            ),
          ),
          BlocProvider(
            create: (context) => CreateInteractionBloc(
              createInteractionUseCase: module.get<CreateInteractionUseCase>(),
            ),
          ),
          BlocProvider(
            create: (context) => EditDeleteInteractionBloc(
              editInteractionUseCase: module.get<EditInteractionUseCase>(),
              deleteInteractionUseCase: module.get<DeleteInteractionUseCase>(),
            ),
          ),
        ],
        child: const RecentInteractionsList(),
      ),
    );
  }
}
