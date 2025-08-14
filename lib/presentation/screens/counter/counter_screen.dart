import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widgets_app/presentation/providers/counter_provider.dart';
import 'package:widgets_app/presentation/providers/theme_provider.dart';

class CounterScreen extends ConsumerWidget {
  static const name = 'counter';

  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {

    final int clickCounter = ref.watch(counterProvider);
    final bool themeBool = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Counter Screen'),
      actions: [
        IconButton(onPressed: () {
          ref.read(themeProvider.notifier).state = !themeBool;
        }, icon: themeBool ? Icon(Icons.light_mode_outlined) : Icon(Icons.dark_mode_outlined))
      ],
      ),
      body: Center(
        child: Text('$clickCounter',style: Theme.of(context).textTheme.titleLarge,),

      ),

      floatingActionButton: FloatingActionButton(
        
        onPressed: () {
        ref.read(counterProvider.notifier).state++;
      },
      child: Icon(Icons.add),
      ),
    );
  }
}
