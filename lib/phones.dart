import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/material.dart';

import 'content.dart';
import 'motion.dart';
import 'theme.dart';

const _shotRatio = 1135 / 540;

class PhoneFrame extends StatelessWidget {
  const PhoneFrame({super.key, required this.asset, required this.width, this.label});
  final String asset;
  final double width;
  final String? label;

  @override
  Widget build(BuildContext context) => Container(
        width: width,
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: ink,
          borderRadius: BorderRadius.circular(width * 0.14),
          boxShadow: const [
            BoxShadow(color: Color(0x40081250), blurRadius: 30, offset: Offset(0, 16)),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(width * 0.14 - 6),
          child: AspectRatio(
            aspectRatio: 1 / _shotRatio,
            child: Image.asset(asset,
                fit: BoxFit.cover, filterQuality: FilterQuality.medium, semanticLabel: label),
          ),
        ),
      );
}

/// The hero: real app screens fanned out, turning on their own, by swipe or by tap.
class PhoneDeck extends StatefulWidget {
  const PhoneDeck({super.key, required this.shots});
  final List<Shot> shots;

  @override
  State<PhoneDeck> createState() => _PhoneDeckState();
}

class _PhoneDeckState extends State<PhoneDeck> {
  int _index = 0;
  bool _hovered = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 3500), (_) {
      if (mounted && !_hovered && !reduceMotion(context)) _step(1);
    });
  }

  void _step(int by) => setState(() => _index = (_index + by) % widget.shots.length);

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final n = widget.shots.length;
    return LayoutBuilder(builder: (context, c) {
      final w = math.min(250.0, c.maxWidth * 0.56);
      final h = (w - 12) * _shotRatio + 12;
      final spread = math.min(w * 0.6, (c.maxWidth - w * 0.84) / 2);

      int offsetOf(int i) {
        var d = (i - _index) % n;
        if (d > n ~/ 2) d -= n;
        return d;
      }

      final visible = [for (var i = 0; i < n; i++) if (offsetOf(i).abs() <= 2) i]
        ..sort((a, b) => offsetOf(b).abs().compareTo(offsetOf(a).abs()));
      const time = Duration(milliseconds: 650);
      const curve = Curves.easeInOutCubic;

      return MouseRegion(
        onEnter: (_) => _hovered = true,
        onExit: (_) => _hovered = false,
        child: GestureDetector(
          onHorizontalDragEnd: (d) => _step((d.primaryVelocity ?? 0) < 0 ? 1 : -1),
          child: Column(children: [
            SizedBox(
              height: h + 48,
              width: c.maxWidth,
              child: Stack(clipBehavior: Clip.none, children: [
                for (final i in visible)
                  AnimatedPositioned(
                    key: ValueKey(i),
                    duration: time,
                    curve: curve,
                    left: (c.maxWidth - w) / 2 + offsetOf(i) * spread,
                    top: 12 + offsetOf(i).abs() * 18.0,
                    child: AnimatedOpacity(
                      duration: time,
                      opacity: offsetOf(i).abs() == 2 ? 0 : 1,
                      child: AnimatedScale(
                        duration: time,
                        curve: curve,
                        scale: offsetOf(i) == 0 ? 1 : 0.84,
                        child: AnimatedRotation(
                          duration: time,
                          curve: curve,
                          turns: offsetOf(i) * 0.018,
                          child: GestureDetector(
                            onTap: () => _step(offsetOf(i)),
                            child: PhoneFrame(
                                asset: widget.shots[i].asset,
                                width: w,
                                label: widget.shots[i].caption),
                          ),
                        ),
                      ),
                    ),
                  ),
              ]),
            ),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(widget.shots[_index].caption,
                  key: ValueKey(_index), style: body(14, color: Colors.white)),
            ),
          ]),
        ),
      );
    });
  }
}

/// Screenshot strip: swipe on touch, drag or use the arrows with a mouse.
class Gallery extends StatefulWidget {
  const Gallery({super.key, required this.shots});
  final List<Shot> shots;

  @override
  State<Gallery> createState() => _GalleryState();
}

class _GalleryState extends State<Gallery> {
  final _controller = ScrollController();

  void _move(int direction) {
    final p = _controller.position;
    _controller.animateTo(
      (p.pixels + direction * p.viewportDimension * 0.8).clamp(0.0, p.maxScrollExtent),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width < phoneBreak ? 180.0 : 220.0;
    return Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
      SizedBox(
        height: (w - 12) * _shotRatio + 90,
        child: ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(
            dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse, PointerDeviceKind.trackpad},
          ),
          child: ListView.separated(
            controller: _controller,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(vertical: 12),
            itemCount: widget.shots.length,
            separatorBuilder: (_, __) => const SizedBox(width: 20),
            itemBuilder: (_, i) => Column(children: [
              HoverLift(
                builder: (_) => PhoneFrame(
                    asset: widget.shots[i].asset, width: w, label: widget.shots[i].caption),
              ),
              const SizedBox(height: 10),
              Text(widget.shots[i].caption, style: body(13, color: muted)),
            ]),
          ),
        ),
      ),
      Row(mainAxisSize: MainAxisSize.min, children: [
        IconButton.outlined(
            tooltip: 'Previous screens', onPressed: () => _move(-1), icon: const Icon(Icons.arrow_back)),
        const SizedBox(width: 8),
        IconButton.outlined(
            tooltip: 'Next screens', onPressed: () => _move(1), icon: const Icon(Icons.arrow_forward)),
      ]),
    ]);
  }
}
