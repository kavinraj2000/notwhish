part of 'notepad_bloc.dart';

enum NotepadStatus { initial, loading, loaded, failure }

class NotepadState extends Equatable {
  final NotepadStatus status;
  final List<NotesModel> notes;
  final String? message;

  const NotepadState({
    required this.status,
    required this.notes,
    this.message,
  });

  factory NotepadState.initial() => const NotepadState(
        status: NotepadStatus.initial,
        notes: [],
      );

  NotepadState copyWith({
    NotepadStatus? status,
    List<NotesModel>? notes,
    String? message,
  }) {
    return NotepadState(
      status: status ?? this.status,
      notes: notes ?? this.notes,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, notes, message];
}