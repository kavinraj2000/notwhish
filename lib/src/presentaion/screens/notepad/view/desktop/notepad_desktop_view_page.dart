import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:notewish/src/core/constants/constants.dart';
import 'package:notewish/src/domain/model/notes_model.dart';
import 'package:notewish/src/presentaion/screens/notepad/bloc/bloc/notepad_bloc.dart';
import 'package:notewish/src/presentaion/widget/note_dialouge_widget.dart';
import 'package:notewish/src/presentaion/widget/notecard_widget.dart';
import 'package:notewish/src/presentaion/widget/sidebar_widget.dart';

class NotespadDesktopviewPage extends StatelessWidget {
  const NotespadDesktopviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Row(
        children: [
          Sidebar(onAdd: () => _showAddNoteDialog(context)),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 36),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Notes',
                    style: TextStyle(
                      fontSize: 56,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF111111),
                      letterSpacing: -1.5,
                    ),
                  ),
                  const SizedBox(height: 32),

                  Expanded(
                    child: BlocBuilder<NotepadBloc, NotepadState>(
                      builder: (context, state) {
                        if (state.status == NotepadStatus.loading) {
                          return const Center(
                            child: CircularProgressIndicator(
                              color: Color(0xFF111111),
                            ),
                          );
                        }

                        if (state.notes.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.sticky_note_2_outlined,
                                  size: 64,
                                  color: Colors.grey.shade300,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'No notes yet',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.grey.shade400,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        return GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithMaxCrossAxisExtent(
                                maxCrossAxisExtent: 260,
                                crossAxisSpacing: 20,
                                mainAxisSpacing: 20,
                                childAspectRatio: 0.88,
                              ),
                          itemCount: state.notes.length,
                          itemBuilder: (context, index) {
                            final NotesModel note = state.notes[index];
                            final color =
                                Constants.COLOR.NOTECOLORS[index %
                                    Constants.COLOR.NOTECOLORS.length];
                            return NoteCard(
                              note: note,
                              color: color,
                              onDelete: () {
                                context.read<NotepadBloc>().add(
                                  DeleteNoteEvent(note.id),
                                );
                                Logger().d(
                                  'DeleteNoteEvent:notepaddesktoppage::${note.id}',
                                );
                              },
                              onEdit: () => _showEditNoteDialog(context, note),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddNoteDialog(BuildContext context) {
    final titleController = TextEditingController();
    final contentController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => NoteDialog(
        title: 'Add Note',
        titleController: titleController,
        contentController: contentController,
        onConfirm: () {
          context.read<NotepadBloc>().add(
            AddNoteEvent(titleController.text, contentController.text),
          );
          Navigator.pop(context);
        },
      ),
    );
  }

  void _showEditNoteDialog(BuildContext context, NotesModel note) {
    final titleController = TextEditingController(text: note.title);
    final contentController = TextEditingController(text: note.content);

    showDialog(
      context: context,
      builder: (_) => NoteDialog(
        title: 'Edit Note',
        titleController: titleController,
        contentController: contentController,
        onConfirm: () {
          Logger().d(
            'editnotedata::${titleController.text}::::${contentController.text}::::${note.id}',
          );
          context.read<NotepadBloc>().add(
            EditNoteEvent(
              note.copyWith(
                title: titleController.text,
                content: contentController.text,
              ),
            ),
          );
          context.pop();
        },
      ),
    );
  }
}
