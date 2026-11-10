import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provariverpod/provider/counter_riverpod.dart';

void main() => runApp(ProviderScope (child: MyApp()));

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      home: CounterScreen(),
    );
  }
}

class CounterScreen extends ConsumerWidget {

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Material App Bar'),),
      body: Center(child: Text('$count')),
      floatingActionButton: Row(children: [
        SizedBox(width: 30,),
        FloatingActionButton(
          onPressed: () {
            ref.read(counterProvider.notifier).reset();
          },
          child: Icon(Icons.exposure_zero),),
        Expanded(child: SizedBox()),
        FloatingActionButton(
          onPressed: () {
            ref.read(counterProvider.notifier).decrement();
          },
          child: Icon(Icons.exposure_minus_1),),
        SizedBox(width: 10,),
        FloatingActionButton(
          onPressed: () {
            ref.read(counterProvider.notifier).increment();
          },
          child: Icon(Icons.plus_one),)
      ],)
    );
  }
}