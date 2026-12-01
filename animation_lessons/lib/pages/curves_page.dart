import 'package:flutter/material.dart';

/// Урок 3: CurvedAnimation меняет «характер» движения.
class CurvesPage extends StatefulWidget {
  const CurvesPage({super.key});

  @override
  State<CurvesPage> createState() => _CurvesPageState();
}

class _CurvesPageState extends State<CurvesPage>
    with SingleTickerProviderStateMixin {
  static const _curves = <String, Curve>{
    'linear': Curves.linear,
    'easeIn': Curves.easeIn,
    'easeInOut': Curves.easeInOut,
    'bounceOut': Curves.bounceOut,
    'elasticOut': Curves.elasticOut,
    'fastOutSlowIn': Curves.fastOutSlowIn,
    'decelerate': Curves.decelerate,
  };

  late final AnimationController _controller;
  late CurvedAnimation _curved;
  String _curveName = 'bounceOut';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _curved = CurvedAnimation(parent: _controller, curve: _curves[_curveName]!);
  }

  void _selectCurve(String name) {
    setState(() {
      _curveName = name;
      _curved.dispose();
      _curved = CurvedAnimation(parent: _controller, curve: _curves[name]!);
    });
    _controller.forward(from: 0);
  }

  @override
  void dispose() {
    _curved.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Curves')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final name in _curves.keys)
                  ChoiceChip(
                    label: Text(name),
                    selected: name == _curveName,
                    onSelected: (_) => _selectCurve(name),
                  ),
              ],
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                const ball = 60.0;
                final maxDrop = constraints.maxHeight - ball - 16;
                return AnimatedBuilder(
                  animation: _curved,
                  builder: (context, child) => Stack(
                    children: [
                      Positioned(
                        left: constraints.maxWidth / 2 - ball / 2,
                        top: 8 + maxDrop * _curved.value,
                        child: child!,
                      ),
                    ],
                  ),
                  child: Container(
                    width: ball,
                    height: ball,
                    decoration: const BoxDecoration(
                      color: Colors.pink,
                      shape: BoxShape.circle,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _controller.forward(from: 0),
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}
