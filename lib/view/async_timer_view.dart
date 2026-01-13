import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_notifier_async_timer_app/vm/async_timer_notifier.dart';

class TimerPage extends ConsumerWidget {
  const TimerPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timer = ref.watch(timerProvider);

    return timer.when(
      data: (count) => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('$count', style: const TextStyle(fontSize: 32)),
          ElevatedButton(
            onPressed: () =>
                ref.read(timerProvider.notifier).start(),
            child: const Text('Start'),
          ),
          ElevatedButton(
            onPressed: () =>
                ref.read(timerProvider.notifier).stop(),
            child: const Text('Stop'),
          ),
        ],
      ),
      loading: () => const CircularProgressIndicator(),
      error: (e, _) => Text(e.toString()),
    );
  }
}