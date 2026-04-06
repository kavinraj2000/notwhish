import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notewish/app/app.dart';
import 'package:notewish/firebase_options.dart';
import 'package:notewish/src/auth/bloc/bloc/auth_bloc.dart';
import 'package:notewish/src/auth/repo/auth_repo.dart';
import 'package:notewish/src/core/helper/store_helper.dart';
import 'package:notewish/src/domain/database/sembast.dart';
import 'package:notewish/src/domain/datasource/localdb_data.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  debugPrint("Background message: ${message.messageId}");
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseMessaging.onBackgroundMessage(
    _firebaseMessagingBackgroundHandler,
  );

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider<Sembast>(
          create: (_) => Sembast(),
        ),

        RepositoryProvider<StoreHelper>(
          create: (context) => StoreHelper(
            context.read<Sembast>(),
          ),
        ),

        RepositoryProvider<LocaldbData>(
          create: (context) => LocaldbData(
            context.read<StoreHelper>(),
          ),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AuthBloc>(
            create: (_) => AuthBloc(Authrepo()),
          ),
        ],
        child: const App(),
      ),
    ),
  );
}
