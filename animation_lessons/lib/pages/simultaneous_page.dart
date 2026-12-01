import 'package:flutter/material.dart';

/// Урок 4: один контроллер — несколько Tween одновременно.
class SimultaneousPage extends StatefulWidget {
  const SimultaneousPage({super.key});

  @override
  State<SimultaneousPage> createState() => _SimultaneousPageState();
}

class _SimultaneousPageState extends State<SimultaneousPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Одновременная анимация')),
      body: Center(child: AnimatedLogo(animation: _animation)),
    );
  }
}

/// AnimatedWidget сам подписывается на animation и перестраивается.
class AnimatedLogo extends AnimatedWidget {
  const AnimatedLogo({super.key, required Animation<double> animation})
      : super(listenable: animation);

  // Tween-ы без состояния — можно сделать static.
  static final _opacity = Tween<double>(begin: 0.1, end: 1);
  static final _size = Tween<double>(begin: 40, end: 240);
  static final _turns = Tween<double>(begin: 0, end: 0.5);
  static final _color = ColorTween(begin: Colors.blue, end: Colors.pink);

  @override
  Widget build(BuildContext context) {
    final animation = listenable as Animation<double>;
    return Opacity(
      opacity: _opacity.evaluate(animation),
      child: Transform.rotate(
        angle: _turns.evaluate(animation) * 3.1415926 * 2,
        child: Container(
          width: _size.evaluate(animation),
          height: _size.evaluate(animation),
          decoration: BoxDecoration(
            color: _color.evaluate(animation),
            borderRadius: BorderRadius.circular(24),
          ),
          child: const FlutterLogo(),
        ),
      ),
    );
  }
}
