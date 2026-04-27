import 'package:family_relationships/family_relationships.dart';

class InteractionsRepositoryImpl implements InteractionsRepository {
  InteractionsRepositoryImpl(
      {required InteractionsRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final InteractionsRemoteDataSource _remoteDataSource;
  @override
  Future<InteractionModel> createInteraction(
      {required CreateInteractionUseCaseParams params}) async {
    final result =
        await _remoteDataSource.createInteraction(CreateInteractionRequestDto(
      contactName: params.contactName,
      interactionType: params.interactionType,
      emotionalState: params.emotionalState,
      comment: params.comment,
    ));
    final data = result.data;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<void> deleteInteraction(
      {required DeleteInteractionUseCaseParams params}) async {
    return await _remoteDataSource.deleteInteraction(
      id: params.id,
    );
  }

  @override
  Future<InteractionModel> editInteraction(
      {required EditInteractionUseCaseParams params}) async {
    final result = await _remoteDataSource.editInteraction(
      id: params.interactionId,
      request: EditInteractionRequestDto(
        contactName: params.contactName,
        interactionType: params.interactionType,
        emotionalState: params.emotionalState,
        comment: params.comment,
      ),
    );
    final data = result.data;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }

  @override
  Future<GetInteractionsModel> getInteractions(
      {InteractionsQueryUseCaseParams? query}) async {
    final result = await _remoteDataSource.getInteractions(
      InteractionsQueryDto(
        createdAtFrom: query?.createdAtFrom,
        createdAtTo: query?.createdAtTo,
        interactionType: query?.interactionType,
        ordering: query?.ordering,
        page: query?.page,
        pageSize: query?.pageSize,
        status: query?.status,
      ),
    );
    final data = result.data;

    if (data == null) throw Exception('No data found');

    return data.toEntity();
  }
}
