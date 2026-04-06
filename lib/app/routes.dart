import 'package:go_router/go_router.dart';
import 'package:notewish/app/route_name.dart';
import 'package:notewish/src/auth/view/auth_view.dart';
import 'package:notewish/src/presentaion/screens/home/view/homepage_view.dart';
import 'package:notewish/src/presentaion/screens/notepad/view/notepad_view.dart';

class Routes {
   final GoRouter router = GoRouter(
    initialLocation: RouteName.home,
    routes: [
      GoRoute(
        name: RouteName.login,
        path: RouteName.login,
        builder: (context, state) => const AuthView(),
      ),
         GoRoute(
        name: RouteName.home,
        path: RouteName.home,
        builder: (context, state) => const DailyRoutineApp(),
      ),
      GoRoute(
        name: RouteName.notepad,
        path: RouteName.notepad,
        builder: (context, state) => const NotepadView(),
      ),
    ],
  );
}
