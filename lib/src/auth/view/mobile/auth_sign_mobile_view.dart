import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:notewish/src/auth/bloc/bloc/auth_bloc.dart';

class AuthSignupMobileView extends StatelessWidget {
  AuthSignupMobileView({super.key});

  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Signup")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: FormBuilder(
          key: _formKey,
          child: Column(
            children: [
              FormBuilderTextField(
                name: 'email',
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              FormBuilderTextField(
                name: 'password',
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password'),
              ),
              ElevatedButton(
                onPressed: () {
                  final form = _formKey.currentState;
                  if (form != null && form.saveAndValidate()) {
                    context.read<AuthBloc>().add(
                          SignUpEvent(
                            form.value['email'],
                            form.value['password'],
                          ),
                        );
                  }
                },
                child: const Text("Signup"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
