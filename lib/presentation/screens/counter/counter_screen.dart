import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widgets_app/presentation/providers/counter_provider.dart';
import 'package:widgets_app/presentation/providers/theme_provider.dart';

class CounterScreen extends ConsumerWidget {

  static const name = 'counter_screen';

  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final int clickCounter = ref.watch(counterProvider);
    final bool iconCounter = ref.watch(iconProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('Counter Screen'),
        actions: [
          IconButton(
            onPressed: (){
              ref.read(iconProvider.notifier).state = !iconCounter;
            }, 
            icon: Icon(
              iconCounter ? Icons.dark_mode_outlined : Icons.light_mode_outlined
            )
          ),
        ],
      ),
      body: Center(
        child: Text('valor: $clickCounter', style: TextStyle(fontSize: 40)),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: (){
          ref.read(counterProvider.notifier).state++;
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}