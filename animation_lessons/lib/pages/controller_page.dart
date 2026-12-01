import 'package:flutter/material.dart';

/// Урок 1: AnimationController выдаёт значения 0..1 за duration,
/// Tween переводит их в нужный диапазон (здесь — размер в пикселях).
class ControllerPage extends StatefulWidget {
  const ControllerPage({super.key});

  @override
  State<ControllerPage> createState() => _ControllerPageState();
}

// SingleTickerProviderStateMixin даёт vsync — синхронизацию с кадрами экрана.
class _ControllerPageState extends State<ControllerPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _size;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _size = Tween<double>(begin: 40, end: 260).animate(_controller)
      // Каждый новый кадр — перерисовка.
      ..addListener(() => setState(() {}));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose(); // обязательно, иначе утечка тикера
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AnimationController')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 260,
              height: 260,
              child: Center(
                child: FlutterLogo(size: _size.value),
              ),
            ),
            Text('controller.value = ${_controller.value.toStringAsFixed(2)}'),
            Text('size = ${_size.value.toStringAsFixed(0)} px'),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _controller.forward(from: 0),
        child: const Icon(Icons.replay),
      ),
    );
  }
}
