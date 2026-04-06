part of 'notepad_bloc.dart';

sealed class NotepadEvent extends Equatable {
  const NotepadEvent();

  @override
  List<Object?> get props => [];
}

class LoadNotes extends NotepadEvent {
  const LoadNotes();
}

class NotesUpdated extends NotepadEvent {
  final List<NotesModel> notes;
  const NotesUpdated(this.notes);

  @override
  List<Object?> get props => [notes];
}

class AddNoteEvent extends NotepadEvent {
  final String title;
  final String content;
  const AddNoteEvent(this.title, this.content);

  @override
  List<Object?> get props => [title, content];
}

class EditNoteEvent extends NotepadEvent {
  final NotesModel note;
  const EditNoteEvent(this.note);

  @override
  List<Object?> get props => [note];
}

class DeleteNoteEvent extends NotepadEvent {
  final String id;
  const DeleteNoteEvent(this.id);

  @override
  List<Object?> get props => [id];
}