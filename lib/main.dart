import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'content.dart';
import 'motion.dart';
import 'phones.dart';
import 'theme.dart';

void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: '${Profile.name} — ${Profile.title}',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(),
        home: const HomePage(),
      );
}

Future<void> _open(String url) async {
  // Relative links (like cv.pdf) resolve against the site's own address.
  await launchUrl(Uri.base.resolve(url), mode: LaunchMode.externalApplication);
}

double _gutter(double width) => width < phoneBreak ? 20 : 32;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scroll = ScrollController();
  final _keys = {
    'Work': GlobalKey(),
    'Experience': GlobalKey(),
    'Skills': GlobalKey(),
    'Contact': GlobalKey(),
  };

  void _go(String section) {
    final target = _keys[section]?.currentContext;
    if (target != null) {
      Scrollable.ensureVisible(target,
          duration: const Duration(milliseconds: 700), curve: Curves.easeInOutCubic);
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: Column(children: [
        _NavBar(sections: _keys.keys.toList(), onGo: _go, scroll: _scroll),
        Expanded(
          child: SingleChildScrollView(
            controller: _scroll,
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              _Band(child: _Hero(onWork: () => _go('Work'), onContact: () => _go('Contact'))),
              const _Centered(child: _Stats()),
              _Centered(
                child: _Section(key: _keys['Work'], title: 'Featured work', child: const _Featured()),
              ),
              _Centered(
                child: _Section(
                  title: 'Live on the stores',
                  subtitle: 'Client apps I build, maintain and release.',
                  child: _Grid(projects: storeApps),
                ),
              ),
              _Centered(child: _Section(title: 'More projects', child: _Grid(projects: otherProjects))),
              _Centered(
                child: _Section(
                    key: _keys['Experience'], title: 'Experience', child: const _Experience()),
              ),
              _Centered(
                child: _Section(key: _keys['Skills'], title: 'Skills', child: const _Skills()),
              ),
              SizedBox(height: width < phoneBreak ? 56 : 96),
              _Band(key: _keys['Contact'], child: const _Contact()),
            ]),
          ),
        ),
      ]),
    );
  }
}

/// Top bar with a thin line showing how far down the page you are.
class _NavBar extends StatelessWidget {
  const _NavBar({required this.sections, required this.onGo, required this.scroll});
  final List<String> sections;
  final void Function(String) onGo;
  final ScrollController scroll;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final wide = width >= desktopBreak;
    return Material(
      color: cobalt,
      child: SafeArea(
        bottom: false,
        child: Column(children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: _gutter(width), vertical: 12),
            child: Row(children: [
              Expanded(
                child: Text(width < 420 ? 'A. Nazeh' : Profile.name,
                    overflow: TextOverflow.ellipsis, style: display(20, color: Colors.white)),
              ),
              if (wide)
                for (final s in sections)
                  TextButton(
                    onPressed: () => onGo(s),
                    child: Text(s, style: body(15, color: Colors.white)),
                  ),
              const SizedBox(width: 8),
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: cobalt),
                onPressed: () => _open(Profile.cvUrl),
                child: const Text('Download CV'),
              ),
              if (!wide)
                PopupMenuButton<String>(
                  tooltip: 'Menu',
                  icon: const Icon(Icons.menu, color: Colors.white),
                  onSelected: onGo,
                  itemBuilder: (_) =>
                      [for (final s in sections) PopupMenuItem(value: s, child: Text(s))],
                ),
            ]),
          ),
          AnimatedBuilder(
            animation: scroll,
            builder: (_, __) {
              var progress = 0.0;
              if (scroll.hasClients && scroll.position.hasContentDimensions) {
                final max = scroll.position.maxScrollExtent;
                if (max > 0) progress = (scroll.offset / max).clamp(0.0, 1.0);
              }
              return Align(
                alignment: AlignmentDirectional.centerStart,
                child: FractionallySizedBox(
                  widthFactor: progress,
                  child: Container(height: 3, color: live),
                ),
              );
            },
          ),
        ]),
      ),
    );
  }
}

class _Centered extends StatelessWidget {
  const _Centered({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1140),
          child: Padding(
            padding:
                EdgeInsets.symmetric(horizontal: _gutter(MediaQuery.sizeOf(context).width)),
            child: SizedBox(width: double.infinity, child: child),
          ),
        ),
      );
}

class _Band extends StatelessWidget {
  const _Band({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      ColoredBox(color: cobalt, child: _Centered(child: child));
}

class _Hero extends StatelessWidget {
  const _Hero({required this.onWork, required this.onContact});
  final VoidCallback onWork;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final wide = width >= desktopBreak;
    final nameSize = width < phoneBreak ? 46.0 : (wide ? 80.0 : 68.0);

    final text = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Rise(child: Text(Profile.name, style: display(nameSize, color: Colors.white))),
      const SizedBox(height: 14),
      Rise(
        delay: 120,
        child: Text(Profile.title, style: display(width < phoneBreak ? 22 : 28, color: live)),
      ),
      const SizedBox(height: 18),
      Rise(
        delay: 220,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: Text(Profile.headline, style: body(17, color: Colors.white)),
        ),
      ),
      const SizedBox(height: 16),
      Rise(
        delay: 300,
        child: Row(children: [
          const _Pulse(),
          const SizedBox(width: 10),
          Flexible(
            child: Text('Open to new opportunities. ${Profile.location}',
                style: body(14, color: Colors.white)),
          ),
        ]),
      ),
      const SizedBox(height: 28),
      Rise(
        delay: 380,
        child: Wrap(spacing: 12, runSpacing: 12, children: [
          FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: live, foregroundColor: ink, padding: const EdgeInsets.all(20)),
            onPressed: onWork,
            child: const Text('See my work'),
          ),
          OutlinedButton(
            style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white54),
                padding: const EdgeInsets.all(20)),
            onPressed: onContact,
            child: const Text('Contact me'),
          ),
        ]),
      ),
    ]);

    const deck = Rise(delay: 250, child: PhoneDeck(shots: _heroShots));

    return Padding(
      padding: EdgeInsets.symmetric(vertical: wide ? 72 : 40),
      child: wide
          ? Row(children: [
              Expanded(flex: 11, child: text),
              const SizedBox(width: 32),
              const Expanded(flex: 10, child: deck),
            ])
          : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              text,
              const SizedBox(height: 40),
              deck,
            ]),
    );
  }
}

const _heroShots = <Shot>[
  Shot('assets/screens/call_incall.png', 'Video calls'),
  Shot('assets/screens/chat_conversation.png', 'Chat in Arabic and English'),
  Shot('assets/screens/mail_compose.png', 'Mail compose'),
  Shot('assets/screens/mail_settings_ar.png', 'Right-to-left Arabic'),
  Shot('assets/screens/assistant_settings.png', 'AI assistant'),
];

class _Pulse extends StatefulWidget {
  const _Pulse();

  @override
  State<_Pulse> createState() => _PulseState();
}

class _PulseState extends State<_Pulse> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(seconds: 2));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    reduceMotion(context) ? _c.stop() : _c.repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _c,
        builder: (_, __) => Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: live,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: live.withValues(alpha: 1 - _c.value), spreadRadius: 9 * _c.value),
            ],
          ),
        ),
      );
}

/// Numbers that count up the first time they are seen.
class _Stats extends StatelessWidget {
  const _Stats();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 48),
      child: LayoutBuilder(builder: (context, c) {
        final cols = c.maxWidth >= 800 ? 4 : 2;
        final w = (c.maxWidth - (cols - 1) * 24) / cols;
        return Wrap(spacing: 24, runSpacing: 28, children: [
          for (final s in stats)
            SizedBox(
              width: w,
              child: Reveal(
                duration: 1400,
                builder: (_, t) =>
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(_count(s.value, t), style: display(48, color: cobalt)),
                  Text(s.label, style: body(15, color: muted)),
                ]),
              ),
            ),
        ]);
      }),
    );
  }

  static String _count(String value, double t) {
    final target = int.parse(value.replaceAll(RegExp(r'[^0-9]'), ''));
    final now = (target * t).round().toString();
    final grouped = now.replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',');
    return value.endsWith('+') ? '$grouped+' : grouped;
  }
}

class _Section extends StatelessWidget {
  const _Section({super.key, required this.title, this.subtitle, required this.child});
  final String title;
  final String? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final small = MediaQuery.sizeOf(context).width < phoneBreak;
    return Padding(
      padding: EdgeInsets.only(top: small ? 64 : 104),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Rise(child: Text(title, style: display(small ? 32 : 44))),
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          Text(subtitle!, style: body(16, color: muted)),
        ],
        const SizedBox(height: 28),
        child,
      ]),
    );
  }
}

class _Featured extends StatelessWidget {
  const _Featured();

  @override
  Widget build(BuildContext context) {
    const p = featured;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(p.name, style: display(28, color: cobalt)),
      const SizedBox(height: 4),
      Text(p.kind, style: body(15, color: muted, weight: FontWeight.w600)),
      const SizedBox(height: 12),
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: Text(p.summary, style: body(17)),
      ),
      const SizedBox(height: 16),
      Gallery(shots: p.shots),
      const SizedBox(height: 24),
      LayoutBuilder(builder: (context, c) {
        final w = c.maxWidth >= 800 ? (c.maxWidth - 32) / 2 : c.maxWidth;
        return Wrap(spacing: 32, runSpacing: 8, children: [
          for (final h in p.highlights) SizedBox(width: w, child: Rise(child: _Bullet(h))),
        ]);
      }),
      const SizedBox(height: 16),
      _Tags(p.stack),
      if (p.link != null) ...[
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: () => _open(p.link!),
          icon: const Icon(Icons.open_in_new, size: 18),
          label: const Text('Open on Google Play'),
        ),
      ],
    ]);
  }
}

class _Grid extends StatelessWidget {
  const _Grid({required this.projects});
  final List<Project> projects;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final cols = c.maxWidth >= 900 ? 3 : (c.maxWidth >= 560 ? 2 : 1);
      final w = (c.maxWidth - (cols - 1) * 20) / cols;
      return Wrap(spacing: 20, runSpacing: 20, children: [
        for (var i = 0; i < projects.length; i++)
          SizedBox(width: w, child: Rise(delay: (i % cols) * 100, child: _Card(projects[i]))),
      ]);
    });
  }
}

class _Card extends StatelessWidget {
  const _Card(this.p);
  final Project p;

  @override
  Widget build(BuildContext context) => HoverLift(
        builder: (hovered) => AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: hovered ? cobalt : line),
            boxShadow: [
              if (hovered)
                const BoxShadow(color: Color(0x221B3FD6), blurRadius: 30, offset: Offset(0, 14)),
            ],
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(p.name, style: display(22)),
            const SizedBox(height: 4),
            Text(p.kind, style: body(13, color: cobalt, weight: FontWeight.w700)),
            const SizedBox(height: 10),
            Text(p.summary, style: body(15, color: muted)),
            const SizedBox(height: 14),
            for (final h in p.highlights) _Bullet(h),
            const SizedBox(height: 6),
            _Tags(p.stack),
            if (p.link != null) ...[
              const SizedBox(height: 14),
              TextButton.icon(
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                onPressed: () => _open(p.link!),
                icon: const Icon(Icons.open_in_new, size: 16),
                label: Text(p.linkLabel ?? 'Open'),
              ),
            ],
          ]),
        ),
      );
}

/// A timeline: the line draws itself as each job comes into view.
class _Experience extends StatelessWidget {
  const _Experience();

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      for (final j in jobs)
        Reveal(
          duration: 900,
          builder: (_, t) => Stack(children: [
            PositionedDirectional(
              start: 5,
              top: 10,
              bottom: 0,
              child: FractionallySizedBox(
                alignment: Alignment.topCenter,
                heightFactor: t,
                child: Container(width: 2, color: line),
              ),
            ),
            PositionedDirectional(
              start: 0,
              top: 8,
              child: Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(color: cobalt, shape: BoxShape.circle),
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 32, bottom: 40),
              child: Opacity(
                opacity: t,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(j.role, style: display(22)),
                  const SizedBox(height: 4),
                  Text(j.company, style: body(15, color: cobalt, weight: FontWeight.w700)),
                  Text(j.period, style: body(14, color: muted)),
                  const SizedBox(height: 12),
                  for (final point in j.points) _Bullet(point),
                ]),
              ),
            ),
          ]),
        ),
    ]);
  }
}

class _Skills extends StatelessWidget {
  const _Skills();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final side = c.maxWidth >= 700;
      return Column(children: [
        for (final e in skillGroups.entries)
          Rise(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: line))),
              child: side
                  ? Row(children: [
                      SizedBox(width: 220, child: Text(e.key, style: display(20))),
                      Expanded(child: _Tags(e.value)),
                    ])
                  : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(e.key, style: display(20)),
                      const SizedBox(height: 10),
                      _Tags(e.value),
                    ]),
            ),
          ),
      ]);
    });
  }
}

class _Contact extends StatelessWidget {
  const _Contact();

  @override
  Widget build(BuildContext context) {
    final small = MediaQuery.sizeOf(context).width < phoneBreak;
    final outline = OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        side: const BorderSide(color: Colors.white54),
        padding: const EdgeInsets.all(20));
    return Padding(
      padding: EdgeInsets.symmetric(vertical: small ? 56 : 88),
      child: Rise(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text("Let's build something", style: display(small ? 36 : 56, color: Colors.white)),
          const SizedBox(height: 10),
          Text('Open to senior Flutter roles, remote or in Cairo.',
              style: body(17, color: Colors.white)),
          const SizedBox(height: 28),
          Wrap(spacing: 12, runSpacing: 12, children: [
            FilledButton(
              style: FilledButton.styleFrom(
                  backgroundColor: live, foregroundColor: ink, padding: const EdgeInsets.all(20)),
              onPressed: () => _open('mailto:${Profile.email}'),
              child: const Text('Email me'),
            ),
            OutlinedButton(
                style: outline,
                onPressed: () => _open(Profile.linkedin),
                child: const Text('LinkedIn')),
            OutlinedButton(
                style: outline,
                onPressed: () => _open(Profile.github),
                child: const Text('GitHub')),
          ]),
          const SizedBox(height: 16),
          SelectableText(Profile.email, style: body(15, color: Colors.white)),
          const SizedBox(height: 32),
          Text('© ${DateTime.now().year} ${Profile.name}. Built with Flutter Web.',
              style: body(13, color: Colors.white70)),
        ]),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Padding(
            padding: EdgeInsetsDirectional.only(top: 9, end: 10),
            child: Icon(Icons.circle, size: 7, color: cobalt),
          ),
          Expanded(child: Text(text, style: body(15))),
        ]),
      );
}

class _Tags extends StatelessWidget {
  const _Tags(this.tags);
  final List<String> tags;

  @override
  Widget build(BuildContext context) => Wrap(spacing: 8, runSpacing: 8, children: [
        for (final t in tags)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFE8ECFB),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(t, style: body(13, color: ink, weight: FontWeight.w600)),
          ),
      ]);
}
