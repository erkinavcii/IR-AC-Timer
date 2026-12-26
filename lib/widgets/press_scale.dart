import 'package:flutter/material.dart';

/// Makes a custom-drawn button answer the finger: it shrinks a little while
/// pressed and comes back on release. An ink ripple would be hidden behind
/// these gradient cards. Stays still when the system asks for reduced motion.
class PressScale extends StatefulWidget {
  final VoidCallback? onTap;
  final double pressedScale;
  final Widget child;

  const PressScale({
    super.key,
    required this.onTap,
    required this.child,
    this.pressedScale = 0.96,
  });

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> {
  bool _pressed = false;

  void _set(bool pressed) {
    if (_pressed != pressed) setState(() => _pressed = pressed);
  }

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap,
      onTapDown: (_) => _set(true),
      onTapUp: (_) => _set(false),
      onTapCancel: () => _set(false),
      child: AnimatedScale(
        scale: _pressed && !still ? widget.pressedScale : 1,
        duration: Duration(milliseconds: _pressed ? 60 : 180),
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}
