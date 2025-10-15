import 'package:family_relationships/family_relationships.dart';

abstract interface class InteractionsRepository {
  Future<GetInteractionsModel> getInteractions(
      {InteractionsQueryUseCaseParams? query});
  Future<InteractionModel> createInteraction(
      {required CreateInteractionUseCaseParams params});
  Future<void> deleteInteraction({
    required DeleteInteractionUseCaseParams params,
  });
  Future<InteractionModel> editInteraction({
    required EditInteractionUseCaseParams params,
  });
}
