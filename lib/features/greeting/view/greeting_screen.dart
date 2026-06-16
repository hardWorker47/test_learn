import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/greeting_bloc.dart';

@RoutePage()
class GreetingScreen extends StatelessWidget {
  GreetingScreen({super.key});

  final GreetingBloc bloc = GreetingBloc();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => bloc, child: const _GreetingView());
  }
}

class _GreetingView extends StatelessWidget {
  const _GreetingView();

  @override
  Widget build(BuildContext context) {
    return BlocListener<GreetingBloc, GreetingState>(
      listenWhen: (previous, current) =>
          previous.closeScreenRequest != current.closeScreenRequest,
      listener: (context, state) {
        context.maybePop();
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Второй экран')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: BlocBuilder<GreetingBloc, GreetingState>(
              builder: (context, state) {
                if (state.isLoading) {
                  return const CircularProgressIndicator();
                }

                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Привет, ${state.name}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: () {
                        context.read<GreetingBloc>().add(
                          const GreetingContinuePressed(),
                        );
                      },
                      child: const Text('Продолжить'),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
