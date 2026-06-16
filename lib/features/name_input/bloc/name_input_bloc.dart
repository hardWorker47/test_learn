import 'package:flutter_bloc/flutter_bloc.dart';

import '../../shared/name_file_storage.dart';

sealed class NameInputEvent {
  const NameInputEvent();
}

final class NameChanged extends NameInputEvent {
  const NameChanged(this.name);

  final String name;
}

final class NameCleared extends NameInputEvent {
  const NameCleared();
}

final class NameSubmitted extends NameInputEvent {
  const NameSubmitted();
}

final class NameInputState {
  const NameInputState({
    this.name = '',
    this.validationError,
    this.isSaving = false,
    this.openGreetingScreenRequest = 0,
  });

  final String name;
  final String? validationError;
  final bool isSaving;
  final int openGreetingScreenRequest;

  bool get canContinue =>
      name.trim().isNotEmpty && validationError == null && !isSaving;

  NameInputState copyWith({
    String? name,
    String? validationError,
    bool? isSaving,
    int? openGreetingScreenRequest,
  }) {
    return NameInputState(
      name: name ?? this.name,
      validationError: validationError,
      isSaving: isSaving ?? this.isSaving,
      openGreetingScreenRequest:
          openGreetingScreenRequest ?? this.openGreetingScreenRequest,
    );
  }
}

class NameInputBloc extends Bloc<NameInputEvent, NameInputState> {
  NameInputBloc() : super(const NameInputState()) {
    on<NameChanged>(_onNameChanged);
    on<NameCleared>(_onNameCleared);
    on<NameSubmitted>(_onNameSubmitted);
  }

  final NameFileStorage _storage = NameFileStorage();

  void _onNameChanged(NameChanged event, Emitter<NameInputState> emit) {
    emit(
      state.copyWith(
        name: event.name,
        validationError: _validateName(event.name),
      ),
    );
  }

  void _onNameCleared(NameCleared event, Emitter<NameInputState> emit) {
    emit(const NameInputState());
  }

  Future<void> _onNameSubmitted(
    NameSubmitted event,
    Emitter<NameInputState> emit,
  ) async {
    final trimmedName = state.name.trim();
    final validationError = _validateName(trimmedName);
    if (validationError != null) {
      emit(state.copyWith(name: trimmedName, validationError: validationError));
      return;
    }

    emit(
      state.copyWith(name: trimmedName, validationError: null, isSaving: true),
    );
    await _storage.saveName(trimmedName);
    emit(
      state.copyWith(
        name: trimmedName,
        validationError: null,
        isSaving: false,
        openGreetingScreenRequest: state.openGreetingScreenRequest + 1,
      ),
    );
  }

  String? _validateName(String rawName) {
    final name = rawName.trim();

    if (name.isEmpty) {
      return 'Введите имя';
    }

    if (name.length < 5 || name.length > 15) {
      return 'Длина имени должна быть от 5 до 15 символов';
    }

    final firstLetter = name[0];
    if (firstLetter != firstLetter.toUpperCase()) {
      return 'Первая буква должна быть большой';
    }

    return null;
  }
}
