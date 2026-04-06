import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:notewish/src/core/constants/constants.dart';
import 'package:notewish/src/domain/model/notes_model.dart';
import 'package:notewish/src/presentaion/screens/notepad/bloc/bloc/notepad_bloc.dart';
import 'package:notewish/src/presentaion/widget/note_dialouge_widget.dart';

class NotepadMobileViewPage extends StatefulWidget {
  const NotepadMobileViewPage({super.key});

  @override
  State<NotepadMobileViewPage> createState() => _NotepadMobileViewPageState();
}

class _NotepadMobileViewPageState extends State<NotepadMobileViewPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Color _colorForIndex(int index) => Constants.COLOR.SIDEBARDOTCOLORS[
      index % Constants.COLOR.SIDEBARDOTCOLORS.length];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      body: BlocBuilder<NotepadBloc, NotepadState>(
        builder: (context, state) {
          if (state.status == NotepadStatus.loading) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFFFF9500)),
            );
          }

          if (state.notes.isEmpty) {
            return _EmptyState(onAdd: () => _showAddNoteDialog(context));
          }

          return Column(
            children: [
              // ── PageView of note cards ───────────────────────────
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: state.notes.length,
                  onPageChanged: (i) => setState(() => _currentPage = i),
                  itemBuilder: (context, index) {
                    final note = state.notes[index];
                    final color = _colorForIndex(index);
                    final progress =
                        ((index + 1) / state.notes.length * 100).round();
                    return _NoteCardPage(
                      note: note,
                      color: color,
                      progress: progress,
                      totalNotes: state.notes.length,
                      currentIndex: index,
                      // FIX: callbacks are passed from the parent StatefulWidget
                      // so _NoteCardPage (a StatelessWidget) never needs to call
                      // private parent methods directly.
                      onEdit: () => _showEditNoteDialog(context, note),
                      onDelete: () => context
                          .read<NotepadBloc>()
                          .add(DeleteNoteEvent(note.id)),
                    );
                  },
                ),
              ),

              // ── Dot indicator ────────────────────────────────────
              if (state.notes.length > 1)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _DotIndicator(
                    count: state.notes.length,
                    current: _currentPage,
                    activeColor: _colorForIndex(_currentPage),
                  ),
                ),

              // ── Bottom bar ───────────────────────────────────────
              _BottomBar(
                noteColor: _colorForIndex(_currentPage),
                onAdd: () => _showAddNoteDialog(context),
                onGridView: () {
                  // TODO: navigate to desktop/grid view
                },
              ),
            ],
          );
        },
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
          context.read<NotepadBloc>().add(
                EditNoteEvent(
                  note.copyWith(
                    title: titleController.text,
                    content: contentController.text,
                  ),
                ),
              );
          Navigator.pop(context);
        },
      ),
    );
  }
}

// ── Note card page ─────────────────────────────────────────────────────────

class _NoteCardPage extends StatelessWidget {
  const _NoteCardPage({
    required this.note,
    required this.color,
    required this.progress,
    required this.totalNotes,
    required this.currentIndex,
    required this.onEdit,
    required this.onDelete,
  });

  final NotesModel note;
  final Color color;
  final int progress;
  final int totalNotes;
  final int currentIndex;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dateStr = DateFormat('EEEE d').format(now).toUpperCase();
    final yearStr = DateFormat('yyyy').format(now);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 56, 16, 8),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(36),
        ),
        child: Stack(
          children: [
            // ── Three-dot popup menu ───────────────────────────────
            Positioned(
              top: 16,
              right: 16,
              child: PopupMenuButton<String>(
                icon: const Icon(Icons.more_horiz, color: Colors.white70),
                color: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                onSelected: (v) {
                  if (v == 'edit') onEdit();
                  if (v == 'delete') onDelete();
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'edit', child: Text('Edit')),
                  PopupMenuItem(
                    value: 'delete',
                    child: Text('Delete',
                        style: TextStyle(color: Colors.redAccent)),
                  ),
                ],
              ),
            ),

            // ── Main content ───────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 48, 28, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Opening quote mark
                  Text(
                    '\u201C',
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 72,
                      height: 0.9,
                      color: Colors.white.withOpacity(0.9),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Note title
                  Text(
                    note.title,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      height: 1.2,
                      letterSpacing: -0.5,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Note content — takes remaining vertical space
                  Expanded(
                    child: Text(
                      note.content,
                      maxLines: 6,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.white.withOpacity(0.82),
                        height: 1.6,
                      ),
                    ),
                  ),

                  // Progress bar + badge
                  _ProgressRow(progress: progress),

                  const SizedBox(height: 16),

                  // Date
                  Row(
                    children: [
                      Text(
                        dateStr,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.white70,
                          letterSpacing: 1.8,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        yearStr,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white.withOpacity(0.38),
                          letterSpacing: 1.8,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // FIX: action row using _ActionIcon (IconData + VoidCallback).
                  // Previously _ShareIcon accepted an IconButton widget as its
                  // field and then wrapped it in yet another IconButton — causing
                  // a widget-inside-widget type error and a missing comma compile
                  // error. Now each icon is a simple GestureDetector + Icon.
                  Row(
                    children: [
                      _ActionIcon(
                        icon: Icons.edit_outlined,
                        onTap: onEdit,
                      ),
                      const SizedBox(width: 20),
                      _ActionIcon(
                        icon: Icons.delete_outline,
                        onTap: onDelete,
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // App label
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'NoteWish',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Colors.white.withOpacity(0.5),
                            letterSpacing: 0.5,
                          ),
                        ),
                        Text(
                          'by you',
                          style: TextStyle(
                            fontSize: 9,
                            color: Colors.white.withOpacity(0.3),
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Progress row ───────────────────────────────────────────────────────────

class _ProgressRow extends StatelessWidget {
  const _ProgressRow({required this.progress});
  final int progress;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: progress / 100,
              backgroundColor: Colors.white24,
              valueColor: const AlwaysStoppedAnimation(Colors.white),
              minHeight: 2,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(0.2),
          ),
          alignment: Alignment.center,
          child: Text(
            '$progress%',
            style: const TextStyle(
              fontSize: 9,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

// ── Action icon ────────────────────────────────────────────────────────────
// FIX: replaces the broken _ShareIcon.
// Old code:  field type was IconButton (a Widget), then it was placed inside
//            another IconButton — double-wrapping and a missing comma error.
// New code:  accepts IconData + VoidCallback only. Clean and type-safe.

class _ActionIcon extends StatelessWidget {
  const _ActionIcon({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Icon(
        icon,
        color: Colors.white.withOpacity(0.75),
        size: 22,
      ),
    );
  }
}

// ── Dot indicator ──────────────────────────────────────────────────────────

class _DotIndicator extends StatelessWidget {
  const _DotIndicator({
    required this.count,
    required this.current,
    required this.activeColor,
  });

  final int count;
  final int current;
  final Color activeColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final isActive = i == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: isActive ? 22 : 7,
          height: 7,
          decoration: BoxDecoration(
            color: isActive ? activeColor : const Color(0xFFCCCCCC),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}

// ── Bottom bar ─────────────────────────────────────────────────────────────

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.noteColor,
    required this.onAdd,
    required this.onGridView,
  });

  final Color noteColor;
  final VoidCallback onAdd;
  final VoidCallback onGridView;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Label pill
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFF2F2F7),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Notes',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF333333),
              ),
            ),
          ),

          const Spacer(),

          // Colored add FAB — color animates with the active note card
          GestureDetector(
            onTap: onAdd,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: noteColor,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 22),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Empty state ────────────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onAdd});
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.sticky_note_2_outlined,
              size: 72, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            'No notes yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade400,
            ),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            onTap: onAdd,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              decoration: BoxDecoration(
                color: const Color(0xFFFF9500),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Text(
                'Add your first note',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}