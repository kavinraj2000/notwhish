import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notewish/src/auth/bloc/bloc/auth_bloc.dart';
import 'package:notewish/src/auth/repo/auth_repo.dart';
import 'package:notewish/src/auth/view/mobile/auth_login_mobile_view.dart';

class AuthView extends StatelessWidget {
  const AuthView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(Authrepo()),
      child: AuthLoginMobileView(),
    );
  }
}
