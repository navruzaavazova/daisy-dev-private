import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'edit_remove_event_event.dart';
part 'edit_remove_event_state.dart';

class EditRemoveEventBloc extends Bloc<EditRemoveEventEvent, EditRemoveEventState> {
  EditRemoveEventBloc() : super(EditRemoveEventInitial()) {
    on<EditRemoveEventEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
