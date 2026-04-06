import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notewish/src/domain/datasource/localdb_data.dart';
import 'package:notewish/src/presentaion/screens/notepad/bloc/bloc/notepad_bloc.dart';
import 'package:notewish/src/presentaion/screens/notepad/repo/notepad_repo.dart';
import 'package:notewish/src/presentaion/screens/notepad/view/desktop/notepad_desktop_view_page.dart';
import 'package:notewish/src/presentaion/screens/notepad/view/mobile/notepad_mobile_view_page.dart';
import 'package:responsive_framework/responsive_framework.dart';

class NotepadView extends StatelessWidget {
  const NotepadView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final repo = NotepadRepo(
          FirebaseFirestore.instance
          // context.read<LocaldbData>(),
        );

        ;

        return NotepadBloc(repo)..add(LoadNotes());
      },
      child: ResponsiveValue<Widget>(
        context,
        defaultValue: const NotespadDesktopviewPage(),
        conditionalValues: [
          const Condition.smallerThan(
            name: TABLET,
            value: NotepadMobileViewPage(),
          ),
        ],
      ).value,
    );
  }
}
