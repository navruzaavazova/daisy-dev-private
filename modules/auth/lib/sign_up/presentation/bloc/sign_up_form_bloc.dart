import 'package:common_base/common_base.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:network/network.dart';

part 'sign_up_form_event.dart';
part 'sign_up_form_state.dart';
part 'sign_up_form_bloc.freezed.dart';

class SignUpFormBloc extends BaseBloc<SignUpFormEvent, SignUpFormState> {
  SignUpFormBloc() : super(SignUpFormState()) {
    on<NameSignUpFormEvent>(_onName);
    on<AgeSignUpFormEvent>(_onAge);
    on<GenderSignUpFormEvent>(_onGender);
    on<EmailSignUpFormEvent>(_onEmail);
    on<SetPasswordSignUpFormEvent>(_onPassword);
  }

  Future<void> _onEmail(
      EmailSignUpFormEvent event, Emitter<SignUpFormState> emit) async {
    emit(
      state.copyWith(
        email: event.email,
      ),
    );
  }

  Future<void> _onName(
      NameSignUpFormEvent event, Emitter<SignUpFormState> emit) async {
    emit(
      state.copyWith(
        name: event.name,
      ),
    );
  }

  Future<void> _onAge(
      AgeSignUpFormEvent event, Emitter<SignUpFormState> emit) async {
    emit(
      state.copyWith(
        age: event.age,
      ),
    );
  }

  Future<void> _onGender(
      GenderSignUpFormEvent event, Emitter<SignUpFormState> emit) async {
    emit(
      state.copyWith(
        gender: event.gender,
      ),
    );
  }

  Future<void> _onPassword(
      SetPasswordSignUpFormEvent event, Emitter<SignUpFormState> emit) async {
    emit(
      state.copyWith(
        password: event.password,
      ),
    );
  }
}
