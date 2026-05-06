import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'onboarding_voice_event.dart';
part 'onboarding_voice_state.dart';

class OnboardingVoiceBloc extends Bloc<OnboardingVoiceEvent, OnboardingVoiceState> {
  OnboardingVoiceBloc() : super(OnboardingVoiceInitial()) {
    on<OnboardingVoiceEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
