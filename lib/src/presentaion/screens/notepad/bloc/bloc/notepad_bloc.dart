import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:logger/logger.dart';
import 'package:notewish/src/domain/model/notes_model.dart';
import 'package:notewish/src/presentaion/screens/notepad/repo/notepad_repo.dart';

part 'notepad_event.dart';
part 'notepad_state.dart';

class NotepadBloc extends Bloc<NotepadEvent, NotepadState> {
  final NotepadRepo repo;
  StreamSubscription<List<NotesModel>>? _subscription;

  NotepadBloc(this.repo) : super(NotepadState.initial()) {
    on<LoadNotes>(_onLoadNotes);
    on<NotesUpdated>(_onNotesUpdated);
    on<AddNoteEvent>(_onAddNoteEvent);
    on<EditNoteEvent>(_onEditNoteEvent);
    on<DeleteNoteEvent>(_onDeleteNoteEvent);
  }


Future<void> _onLoadNotes(
  LoadNotes event,
  Emitter<NotepadState> emit,
) async {
  emit(state.copyWith(status: NotepadStatus.loading));

  await _subscription?.cancel();

  _subscription = repo.getAllData().listen(
    (notes) {
      emit(state.copyWith(
        status: NotepadStatus.loaded,
        notes: notes,
      ));
    },
    onError: (e) {
      emit(state.copyWith(
        status: NotepadStatus.failure,
        message: e.toString(),
      ));
    },
  );
}
  void _onNotesUpdated(
    NotesUpdated event,
    Emitter<NotepadState> emit,
  ) {
    emit(state.copyWith(status: NotepadStatus.loaded, notes: event.notes));
  }

  Future<void> _onAddNoteEvent(
    AddNoteEvent event,
    Emitter<NotepadState> emit,
  ) async {
    try {
      await repo.addNotes(
        NotesModel(id: '', title: event.title, content: event.content),
      );
    } catch (e) {
      emit(state.copyWith(status: NotepadStatus.failure, message: '$e'));
    }
  }

  Future<void> _onEditNoteEvent(
    EditNoteEvent event,
    Emitter<NotepadState> emit,
  ) async {
    try {
      await repo.updateNotes(event.note);
      Logger().d('notepadbloc:_onEditNoteEvent:${event.note.id}');
    } catch (e) {
      emit(state.copyWith(status: NotepadStatus.failure, message: '$e'));
    }
  }

  Future<void> _onDeleteNoteEvent(
    DeleteNoteEvent event,
    Emitter<NotepadState> emit,
  ) async {
    try {
      await repo.deleteNotes(event.id);
      Logger().d('notepadbloc:_onDeleteNoteEvent:${event.id}');
    } catch (e) {
      emit(state.copyWith(status: NotepadStatus.failure, message: '$e'));
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}