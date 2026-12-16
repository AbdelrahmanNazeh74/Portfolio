import 'package:flutter/material.dart';

bool reduceMotion(BuildContext context) => MediaQuery.maybeDisableAnimationsOf(context) ?? false;

/// Plays once, the first time the widget scrolls into view.
class Reveal extends StatefulWidget {
  const Reveal({super.key, required this.builder, this.delay = 0, this.duration = 700});
  final Widget Function(BuildContext context, double t) builder;
  final int delay;
  final int duration;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: widget.delay + widget.duration),
  );
  late final Animation<double> _t = CurvedAnimation(
    parent: _c,
    curve: Interval(widget.delay / (widget.delay + widget.duration), 1, curve: Curves.easeOutCubic),
  );
  ScrollPosition? _position;
  bool _shown = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _position?.removeListener(_check);
    _position = Scrollable.maybeOf(context)?.position;
    _position?.addListener(_check);
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (_shown || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    if (box.localToGlobal(Offset.zero).dy > MediaQuery.sizeOf(context).height * 0.94) return;
    _shown = true;
    _position?.removeListener(_check);
    reduceMotion(context) ? _c.value = 1 : _c.forward();
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      AnimatedBuilder(animation: _t, builder: (context, _) => widget.builder(context, _t.value));
}

/// Fade and rise used for blocks of content.
class Rise extends StatelessWidget {
  const Rise({super.key, required this.child, this.delay = 0});
  final Widget child;
  final int delay;

  @override
  Widget build(BuildContext context) => Reveal(
        delay: delay,
        builder: (_, t) => Opacity(
          opacity: t,
          child: Transform.translate(offset: Offset(0, 28 * (1 - t)), child: child),
        ),
      );
}

/// Lifts its child while the mouse is over it.
class HoverLift extends StatefulWidget {
  const HoverLift({super.key, required this.builder});
  final Widget Function(bool hovered) builder;

  @override
  State<HoverLift> createState() => _HoverLiftState();
}

class _HoverLiftState extends State<HoverLift> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) => MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          transform: Matrix4.translationValues(0, _hovered ? -6 : 0, 0),
          child: widget.builder(_hovered),
        ),
      );
}
