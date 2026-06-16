import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/name_file_storage.dart';

sealed class GreetingEvent {
  const GreetingEvent();
}

final class GreetingStarted extends GreetingEvent {
  const GreetingStarted();
}

final class GreetingContinuePressed extends GreetingEvent {
  const GreetingContinuePressed();
}

final class GreetingState {
  const GreetingState({
    this.name = '',
    this.isLoading = true,
    this.closeScreenRequest = 0,
  });

  final String name;
  final bool isLoading;
  final int closeScreenRequest;

  GreetingState copyWith({
    String? name,
    bool? isLoading,
    int? closeScreenRequest,
  }) {
    return GreetingState(
      name: name ?? this.name,
      isLoading: isLoading ?? this.isLoading,
      closeScreenRequest: closeScreenRequest ?? this.closeScreenRequest,
    );
  }
}

class GreetingBloc extends Bloc<GreetingEvent, GreetingState> {
  GreetingBloc() : super(const GreetingState()) {
    on<GreetingStarted>(_onGreetingStarted);
    on<GreetingContinuePressed>(_onContinuePressed);
    add(const GreetingStarted());
  }

  final NameFileStorage _storage = NameFileStorage();

  Future<void> _onGreetingStarted(
    GreetingStarted event,
    Emitter<GreetingState> emit,
  ) async {
    final savedName = await _storage.readName();
    emit(state.copyWith(name: savedName, isLoading: false));
  }

  Future<void> _onContinuePressed(
    GreetingContinuePressed event,
    Emitter<GreetingState> emit,
  ) async {
    await _storage.clearName();
    emit(state.copyWith(closeScreenRequest: state.closeScreenRequest + 1));
  }
}
