import 'package:flutter/material.dart';
import 'package:notewish/src/domain/model/notes_model.dart';
import 'package:notewish/src/presentaion/widget/circle_icon_button_widget.dart';

class NoteCard extends StatelessWidget {
  final NotesModel note;
  final Color color;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const NoteCard({
    super.key,
    required this.note,
    required this.color,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final createdAt = note.createdAt ;
    final dateStr = createdAt != null
        ? '${_monthName(createdAt.month)} ${createdAt.day}, ${createdAt.year}'
        : '';

    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              note.title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111111),
                height: 1.35,
              ),
              maxLines: 6,
              overflow: TextOverflow.ellipsis,
            ),
          ),
               Expanded(
            child: Text(
              note.content,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111111),
                height: 1.35,
              ),
              maxLines: 6,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                dateStr,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF333333),
                ),
              ),
              Row(
                children: [
                  CircleIconButton(icon: Icons.edit, onTap: onEdit),
                  const SizedBox(width: 8),
                  CircleIconButton(icon: Icons.delete_outline, onTap: onDelete),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _monthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[month - 1];
  }
}
