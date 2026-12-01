import 'package:flutter/material.dart';

/// Урок 5: поэтапная (staggered) анимация.
/// Один контроллер, у каждого Tween свой Interval — свой отрезок времени.
class StaggeredPage extends StatefulWidget {
  const StaggeredPage({super.key});

  @override
  State<StaggeredPage> createState() => _StaggeredPageState();
}

class _StaggeredPageState extends State<StaggeredPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _implicitBig = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _play() async {
    try {
      await _controller.forward().orCancel;
      await _controller.reverse().orCancel;
    } on TickerCanceled {
      // Страницу закрыли во время анимации — ничего страшного.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Поэтапная анимация')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GestureDetector(
            onTap: _play,
            child: Container(
              height: 300,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.05),
                border: Border.all(color: Colors.black26),
              ),
              child: StaggerAnimation(controller: _controller),
            ),
          ),
          const SizedBox(height: 8),
          const Text('Нажми на область, чтобы запустить.'),
          const Divider(height: 32),
          Text(
            'Неявная (implicit) анимация: AnimatedContainer',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOutBack,
              width: _implicitBig ? 220 : 100,
              height: 100,
              decoration: BoxDecoration(
                color: _implicitBig ? Colors.teal : Colors.orange,
                borderRadius: BorderRadius.circular(_implicitBig ? 50 : 8),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: OutlinedButton(
              onPressed: () => setState(() => _implicitBig = !_implicitBig),
              child: const Text('Изменить'),
            ),
          ),
        ],
      ),
    );
  }
}

class StaggerAnimation extends StatelessWidget {
  StaggerAnimation({super.key, required this.controller})
      : opacity = Tween<double>(begin: 0, end: 1).animate(
          CurvedAnimation(parent: controller, curve: const Interval(0, 0.1)),
        ),
        width = Tween<double>(begin: 50, end: 150).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(0.125, 0.25, curve: Curves.ease),
          ),
        ),
        height = Tween<double>(begin: 50, end: 150).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(0.25, 0.375, curve: Curves.ease),
          ),
        ),
        padding = EdgeInsetsTween(
          begin: const EdgeInsets.only(bottom: 16),
          end: const EdgeInsets.only(bottom: 75),
        ).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(0.25, 0.375, curve: Curves.ease),
          ),
        ),
        borderRadius = BorderRadiusTween(
          begin: BorderRadius.circular(4),
          end: BorderRadius.circular(75),
        ).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(0.375, 0.5, curve: Curves.ease),
          ),
        ),
        color = ColorTween(begin: Colors.indigo[100], end: Colors.orange[400]).animate(
          CurvedAnimation(
            parent: controller,
            curve: const Interval(0.5, 0.75, curve: Curves.ease),
          ),
        );

  final AnimationController controller;
  final Animation<double> opacity;
  final Animation<double> width;
  final Animation<double> height;
  final Animation<EdgeInsets> padding;
  final Animation<BorderRadius?> borderRadius;
  final Animation<Color?> color;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) => Container(
        padding: padding.value,
        alignment: Alignment.bottomCenter,
        child: Opacity(
          opacity: opacity.value,
          child: Container(
            width: width.value,
            height: height.value,
            decoration: BoxDecoration(
              color: color.value,
              border: Border.all(color: Colors.indigo, width: 3),
              borderRadius: borderRadius.value,
            ),
          ),
        ),
      ),
    );
  }
}
