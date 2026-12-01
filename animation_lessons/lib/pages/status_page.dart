import 'package:flutter/material.dart';

/// Урок 2: addStatusListener — реакция на начало и конец анимации;
/// ручное управление: forward, reverse, stop, value.
class StatusPage extends StatefulWidget {
  const StatusPage({super.key});

  @override
  State<StatusPage> createState() => _StatusPageState();
}

class _StatusPageState extends State<StatusPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _rotation;
  bool _loop = true;
  int _cycles = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..addStatusListener(_onStatus);
    _rotation = Tween<double>(begin: 0, end: 1).animate(_controller);
  }

  void _onStatus(AnimationStatus status) {
    if (!_loop) {
      setState(() {});
      return;
    }
    // Туда-обратно бесконечно, пока включён цикл.
    if (status == AnimationStatus.completed) {
      _controller.reverse();
    } else if (status == AnimationStatus.dismissed) {
      setState(() => _cycles++);
      _controller.forward();
    }
    setState(() {});
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Контроль анимации')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: Center(
                // RotationTransition сам слушает анимацию — setState не нужен.
                child: RotationTransition(
                  turns: _rotation,
                  child: const Icon(Icons.settings, size: 160),
                ),
              ),
            ),
            Text('Статус: ${_controller.status.name} · циклов: $_cycles'),
            SwitchListTile(
              title: const Text('Повторять (через статус)'),
              value: _loop,
              onChanged: (value) => setState(() => _loop = value),
            ),
            // Slider двигает анимацию вручную.
            AnimatedBuilder(
              animation: _controller,
              builder: (context, _) => Slider(
                value: _controller.value,
                onChanged: (value) {
                  _controller.stop();
                  _controller.value = value;
                },
              ),
            ),
            Wrap(
              spacing: 8,
              children: [
                FilledButton(onPressed: _controller.forward, child: const Text('forward')),
                FilledButton(onPressed: _controller.reverse, child: const Text('reverse')),
                OutlinedButton(
                  onPressed: () => setState(_controller.stop),
                  child: const Text('stop'),
                ),
                OutlinedButton(
                  onPressed: () => _controller.repeat(),
                  child: const Text('repeat'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
