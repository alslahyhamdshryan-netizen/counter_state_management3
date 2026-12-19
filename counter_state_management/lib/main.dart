import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

void main() => runApp(const ProviderScope(child: CounterDemoApp()));

class CounterDemoApp extends StatelessWidget {
  const CounterDemoApp({super.key});

  @override
  Widget build(BuildContext context) => GetMaterialApp(
        title: 'State Management Counter',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: const Color(0xFF6558D3), useMaterial3: true),
        home: const HomeScreen(),
      );
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Interactive Counter')),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(Icons.tune_rounded, size: 48),
                const SizedBox(height: 12),
                Text('Choose an implementation', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 24),
                _MenuButton(label: 'GetX — GetxController + Obx', icon: Icons.bolt,
                    onPressed: () => Get.to(() => const GetXCounterScreen())),
                const SizedBox(height: 12),
                _MenuButton(label: 'Riverpod 2.x — StateNotifier + ConsumerWidget', icon: Icons.water_drop_outlined,
                    onPressed: () => Get.to(() => const RiverpodCounterScreen())),
              ]),
            ),
          ),
        ),
      );
}

class _MenuButton extends StatelessWidget {
  const _MenuButton({required this.label, required this.icon, required this.onPressed});
  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) => SizedBox(width: double.infinity, child: FilledButton.icon(
      onPressed: onPressed, icon: Icon(icon), label: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14), child: Text(label, textAlign: TextAlign.center))));
}

// Shared immutable state: count, elapsed timer ticks, running flag, and lifecycle log.
class CounterState {
  const CounterState({this.count = 0, this.elapsedSeconds = 0, this.isRunning = false, this.lifecycleEvents = const []});
  final int count;
  final int elapsedSeconds;
  final bool isRunning;
  final List<String> lifecycleEvents;

  CounterState copyWith({int? count, int? elapsedSeconds, bool? isRunning, List<String>? lifecycleEvents}) => CounterState(
        count: count ?? this.count,
        elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
        isRunning: isRunning ?? this.isRunning,
        lifecycleEvents: lifecycleEvents ?? this.lifecycleEvents,
      );
}

String formatDuration(int seconds) => '${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';

// GETX IMPLEMENTATION
class GetCounterController extends GetxController with WidgetsBindingObserver {
  final state = const CounterState().obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    _record('Controller initialized');
  }
  void increment() => state.value = state.value.copyWith(count: state.value.count + 1);
  void decrement() => state.value = state.value.copyWith(count: state.value.count - 1);
  void reset() {
    state.value = state.value.copyWith(count: 0, elapsedSeconds: 0);
  }
  void toggleTimer() => state.value.isRunning ? _pause() : _start();
  void _start() {
    if (state.value.isRunning) return;
    state.value = state.value.copyWith(isRunning: true);
    _record('Timer started');
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      state.value = state.value.copyWith(elapsedSeconds: state.value.elapsedSeconds + 1);
    });
  }
  void _pause() {
    _timer?.cancel();
    _timer = null;
    state.value = state.value.copyWith(isRunning: false);
    _record('Timer paused');
  }
  void _record(String event) {
    final stamp = DateTime.now().toLocal().toString().substring(11, 19);
    state.value = state.value.copyWith(lifecycleEvents: [...state.value.lifecycleEvents, '$stamp  •  $event'].reversed.take(8).toList());
  }
  @override
  void didChangeAppLifecycleState(AppLifecycleState lifecycleState) {
    _record('App lifecycle: ${lifecycleState.name}');
    if (lifecycleState == AppLifecycleState.paused || lifecycleState == AppLifecycleState.inactive || lifecycleState == AppLifecycleState.detached) {
      if (state.value.isRunning) _pause();
    }
  }
  @override
  void onClose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class GetXCounterScreen extends StatelessWidget {
  const GetXCounterScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(GetCounterController());
    return CounterScaffold(title: 'GetX implementation', subtitle: 'GetxController + reactive Obx',
      stateBuilder: (context, controls) => Obx(() => controls(controller.state.value,
        onIncrement: controller.increment, onDecrement: controller.decrement,
        onReset: controller.reset, onToggleTimer: controller.toggleTimer)));
  }
}

// RIVERPOD 2.x IMPLEMENTATION
class RiverpodCounterNotifier extends StateNotifier<CounterState> with WidgetsBindingObserver {
  RiverpodCounterNotifier() : super(const CounterState()) {
    WidgetsBinding.instance.addObserver(this);
    _record('Notifier initialized');
  }
  Timer? _timer;
  void increment() => state = state.copyWith(count: state.count + 1);
  void decrement() => state = state.copyWith(count: state.count - 1);
  void reset() => state = state.copyWith(count: 0, elapsedSeconds: 0);
  void toggleTimer() => state.isRunning ? _pause() : _start();
  void _start() {
    if (state.isRunning) return;
    state = state.copyWith(isRunning: true);
    _record('Timer started');
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => state = state.copyWith(elapsedSeconds: state.elapsedSeconds + 1));
  }
  void _pause() {
    _timer?.cancel(); _timer = null;
    state = state.copyWith(isRunning: false);
    _record('Timer paused');
  }
  void _record(String event) {
    final time = DateTime.now().toLocal().toString().substring(11, 19);
    state = state.copyWith(lifecycleEvents: ['$time  •  $event', ...state.lifecycleEvents].take(8).toList());
  }
  @override
  void didChangeAppLifecycleState(AppLifecycleState lifecycleState) {
    _record('App lifecycle: ${lifecycleState.name}');
    if (lifecycleState == AppLifecycleState.paused || lifecycleState == AppLifecycleState.inactive || lifecycleState == AppLifecycleState.detached) {
      if (state.isRunning) _pause();
    }
  }
  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}

final riverpodCounterProvider = StateNotifierProvider.autoDispose<RiverpodCounterNotifier, CounterState>(
  (ref) => RiverpodCounterNotifier(),
);

class RiverpodCounterScreen extends ConsumerWidget {
  const RiverpodCounterScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(riverpodCounterProvider);
    final notifier = ref.read(riverpodCounterProvider.notifier);
    return CounterScaffold(title: 'Riverpod 2.x implementation', subtitle: 'StateNotifierProvider + ConsumerWidget',
      stateBuilder: (context, controls) => controls(state, onIncrement: notifier.increment,
        onDecrement: notifier.decrement, onReset: notifier.reset, onToggleTimer: notifier.toggleTimer));
  }
}

// Shared UI; both implementations provide the same state and callbacks.
typedef ControlsBuilder = Widget Function(CounterState state, {required VoidCallback onIncrement, required VoidCallback onDecrement, required VoidCallback onReset, required VoidCallback onToggleTimer});
typedef ReactiveBuilder = Widget Function(BuildContext context, ControlsBuilder controls);

class CounterScaffold extends StatelessWidget {
  const CounterScaffold({super.key, required this.title, required this.subtitle, required this.stateBuilder});
  final String title, subtitle;
  final ReactiveBuilder stateBuilder;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: SafeArea(child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 600), child: SingleChildScrollView(
      padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(subtitle, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 20),
        stateBuilder(context, (state, {required onIncrement, required onDecrement, required onReset, required onToggleTimer}) => Column(children: [
          Card(child: Padding(padding: const EdgeInsets.all(24), child: Column(children: [
            Text('COUNTER', style: Theme.of(context).textTheme.labelLarge),
            Text('${state.count}', style: Theme.of(context).textTheme.displayLarge?.copyWith(fontWeight: FontWeight.bold)),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              IconButton.filledTonal(onPressed: onDecrement, icon: const Icon(Icons.remove)),
              const SizedBox(width: 12),
              IconButton.filled(onPressed: onIncrement, icon: const Icon(Icons.add)),
            ]),
            TextButton.icon(onPressed: onReset, icon: const Icon(Icons.restart_alt), label: const Text('Reset counter and timer')),
          ])),
          const SizedBox(height: 12),
          Card(child: Padding(padding: const EdgeInsets.all(20), child: Row(children: [
            const Icon(Icons.timer_outlined, size: 32), const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Elapsed time', style: Theme.of(context).textTheme.labelLarge), Text(formatDuration(state.elapsedSeconds), style: Theme.of(context).textTheme.headlineMedium)])),
            FilledButton.tonalIcon(onPressed: onToggleTimer, icon: Icon(state.isRunning ? Icons.pause : Icons.play_arrow), label: Text(state.isRunning ? 'Pause' : 'Start')),
          ]))),
          const SizedBox(height: 20),
          Row(children: [const Icon(Icons.history), const SizedBox(width: 8), Text('Lifecycle & activity log', style: Theme.of(context).textTheme.titleMedium)]),
          const SizedBox(height: 8),
          Card(child: Padding(padding: const EdgeInsets.all(14), child: state.lifecycleEvents.isEmpty
              ? const Text('Events will appear here. Backgrounding the app pauses the timer automatically.')
              : Column(crossAxisAlignment: CrossAxisAlignment.start, children: state.lifecycleEvents.map((e) => Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Text('•  $e'))).toList()))),
          const SizedBox(height: 8),
          Text('Timer state: ${state.isRunning ? 'Running' : 'Stopped'}', textAlign: TextAlign.center),
        ])),
      ]),
    )))),
  );
}
