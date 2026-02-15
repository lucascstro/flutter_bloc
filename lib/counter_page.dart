import 'package:bloc_app/bloc/count_bloc.dart';
import 'package:bloc_app/bloc/count_event.dart';
import 'package:bloc_app/bloc/count_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterBloc(),
      child: CounterView(),
    );
  }
}

class CounterView extends StatelessWidget {
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Contardor com bloC")),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            BlocBuilder<CounterBloc, CounterState>(
              builder: (count, state) {
                return Text('${state.count}');
              },
            ),
            Padding(
              padding: .only(top: 50),
              child: Row(
                mainAxisAlignment: .center,
                children: [
                  Flex(
                    spacing: 50,
                    direction: .horizontal,
                    children: [
                      IconButton.outlined(
                        onPressed: () =>
                            context.read<CounterBloc>().add(IncrementEvent()),
                        icon: Icon(Icons.add),
                      ),
                      IconButton.outlined(
                        onPressed: () =>
                            context.read<CounterBloc>().add(DecrementEvent()),
                        icon: Icon(Icons.remove),
                      ),
                    ],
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
