import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'motion.dart';
import 'theme.dart';

const _icons = <String, IconData>{
  'Work': Icons.phone_iphone_rounded,
  'Experience': Icons.timeline_rounded,
  'Skills': Icons.auto_awesome_rounded,
  'Contact': Icons.mail_outline_rounded,
};

/// Opens the navigation panel and returns the chosen section, if any.
Future<String?> showSiteMenu(BuildContext context, List<String> sections) {
  return showGeneralDialog<String>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close menu',
    barrierColor: ink.withValues(alpha: 0.35),
    transitionDuration: reduceMotion(context) ? Duration.zero : const Duration(milliseconds: 420),
    pageBuilder: (context, animation, _) => _MenuPanel(sections: sections, animation: animation),
    // The panel animates itself, so the route adds no transition of its own.
    transitionBuilder: (_, __, ___, child) => child,
  );
}

class _MenuPanel extends StatelessWidget {
  const _MenuPanel({required this.sections, required this.animation});
  final List<String> sections;
  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return SafeArea(
      child: Align(
        alignment: Alignment.topRight,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: AnimatedBuilder(
            animation: animation,
            builder: (context, child) {
              final t = Curves.easeOutCubic.transform(animation.value);
              return Opacity(
                opacity: t,
                child: Transform.scale(
                  alignment: Alignment.topRight,
                  scale: 0.9 + 0.1 * t,
                  child: child,
                ),
              );
            },
            child: SizedBox(
              width: math.min(360.0, width - 24),
              child: Material(
                color: Colors.white,
                elevation: 18,
                shadowColor: ink.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(24),
                clipBehavior: Clip.antiAlias,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 16),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 12, bottom: 6),
                      child: Row(children: [
                        Expanded(child: Text('Menu', style: display(24))),
                        IconButton(
                          tooltip: 'Close menu',
                          style: IconButton.styleFrom(backgroundColor: paper),
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close_rounded, color: ink),
                        ),
                      ]),
                    ),
                    for (var i = 0; i < sections.length; i++) _item(context, i),
                  ]),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Each row slides in slightly after the one above it.
  Widget _item(BuildContext context, int i) {
    final section = sections[i];
    final slide = CurvedAnimation(
      parent: animation,
      curve: Interval(0.15 + i * 0.12, math.min(1.0, 0.6 + i * 0.12), curve: Curves.easeOutCubic),
    );
    return FadeTransition(
      opacity: slide,
      child: SlideTransition(
        position: Tween(begin: const Offset(0.18, 0), end: Offset.zero).animate(slide),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          hoverColor: sky.withValues(alpha: 0.55),
          leading: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: sky, borderRadius: BorderRadius.circular(14)),
            child: Icon(_icons[section] ?? Icons.circle, color: cobalt, size: 22),
          ),
          title: Text(section, style: body(17, weight: FontWeight.w700)),
          trailing: const Icon(Icons.chevron_right_rounded, color: muted),
          onTap: () => Navigator.pop(context, section),
        ),
      ),
    );
  }
}
