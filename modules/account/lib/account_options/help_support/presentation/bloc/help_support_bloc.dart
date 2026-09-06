import 'package:account/account.dart';
import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'help_support_event.dart';
part 'help_support_state.dart';
part 'help_support_bloc.freezed.dart';

class HelpSupportBloc extends BaseBloc<HelpSupportEvent, HelpSupportState> {
  HelpSupportBloc({
    required GetFaqUseCase getFaqUseCase,
    required SendSupportRequestUseCase sendSupportRequestUseCase,
    required GetCachedProfileUseCase getCachedProfileUseCase,
  })  : _getFaqUseCase = getFaqUseCase,
        _sendSupportRequestUseCase = sendSupportRequestUseCase,
        _getCachedProfileUseCase = getCachedProfileUseCase,
        super(const HelpSupportState()) {
    on<LoadHelpSupportEvent>(_load);
    on<SendSupportRequestEvent>(_sendRequest);
    on<ResetSupportRequestStatusEvent>(_resetSendRequestStatus);
  }

  final GetFaqUseCase _getFaqUseCase;
  final SendSupportRequestUseCase _sendSupportRequestUseCase;
  final GetCachedProfileUseCase _getCachedProfileUseCase;

  Future<void> _load(
    LoadHelpSupportEvent event,
    Emitter<HelpSupportState> emit,
  ) async {
    emit(state.copyWith(loadFaqStatus: Statuses.loading));

    final profileResult = await _getCachedProfileUseCase(NoParams());

    profileResult.fold(
      onFailure: (_) => null,
      onSuccess: (profile) => emit(state.copyWith(contactEmail: profile?.email)),
    );

    final faqResult = await _getFaqUseCase(NoParams());

    faqResult.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          errorMessage: f.message,
          loadFaqStatus: Statuses.error,
        ),
      ),
      onSuccess: (faq) => emit(
        state.copyWith(
          faq: faq,
          loadFaqStatus: Statuses.success,
        ),
      ),
    );
  }

  Future<void> _sendRequest(
    SendSupportRequestEvent event,
    Emitter<HelpSupportState> emit,
  ) async {
    emit(state.copyWith(sendRequestStatus: Statuses.loading));

    final result = await _sendSupportRequestUseCase(
      SendSupportRequestParams(
        topic: event.topic,
        email: event.email,
        message: event.message,
      ),
    );

    result.fold(
      onFailure: (f) => emit(
        state.copyWith(
          error: f,
          errorMessage: f.message,
          sendRequestStatus: Statuses.error,
        ),
      ),
      onSuccess: (_) => emit(
        state.copyWith(
          contactEmail: event.email,
          sendRequestStatus: Statuses.success,
        ),
      ),
    );
  }

  void _resetSendRequestStatus(
    ResetSupportRequestStatusEvent event,
    Emitter<HelpSupportState> emit,
  ) {
    emit(state.copyWith(sendRequestStatus: Statuses.initial));
  }
}
