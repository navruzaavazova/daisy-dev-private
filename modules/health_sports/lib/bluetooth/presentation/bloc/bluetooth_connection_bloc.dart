import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'bluetooth_connection_event.dart';
part 'bluetooth_connection_state.dart';

class BluetoothConnectionBloc extends Bloc<BluetoothConnectionEvent, BluetoothConnectionState> {
  BluetoothConnectionBloc() : super(BluetoothConnectionInitial()) {
    on<BluetoothConnectionEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
