import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../router/app_router.dart';
import '../bloc/name_input_bloc.dart';

@RoutePage()
class NameInputScreen extends StatelessWidget {
  NameInputScreen({super.key});

  final NameInputBloc bloc = NameInputBloc();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => bloc, child: const _NameInputView());
  }
}

class _NameInputView extends StatefulWidget {
  const _NameInputView();

  @override
  State<_NameInputView> createState() => _NameInputViewState();
}

class _NameInputViewState extends State<_NameInputView> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NameInputBloc, NameInputState>(
      listenWhen: (previous, current) =>
          previous.openGreetingScreenRequest !=
          current.openGreetingScreenRequest,
      listener: (context, state) async {
        final nameInputBloc = context.read<NameInputBloc>();
        await context.pushRoute(GreetingRoute());
        if (!mounted) return;
        _controller.clear();
        nameInputBloc.add(const NameCleared());
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Первый экран')),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: BlocBuilder<NameInputBloc, NameInputState>(
            builder: (context, state) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Как тебя зовут?',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _controller,
                    onChanged: (value) {
                      context.read<NameInputBloc>().add(NameChanged(value));
                    },
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      hintText: 'Введите имя',
                      errorText: state.validationError,
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: state.canContinue
                        ? () {
                            context.read<NameInputBloc>().add(
                              const NameSubmitted(),
                            );
                          }
                        : null,
                    child: Text(
                      state.isSaving ? 'Сохранение...' : 'Продолжить',
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
