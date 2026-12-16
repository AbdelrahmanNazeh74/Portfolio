import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'content.dart';

void main() => runApp(const PortfolioApp());

const _bg = Color(0xFF0B1020);
const _surface = Color(0xFF131A2E);
const _line = Color(0xFF242E4A);
const _text = Color(0xFFE8ECF8);
const _muted = Color(0xFF9AA4C2);
const _accent = Color(0xFF4F7BFF);
const _accent2 = Color(0xFF22C1A4);

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '${Profile.name} — ${Profile.title}',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: _bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _accent,
          brightness: Brightness.dark,
        ).copyWith(surface: _surface, primary: _accent),
        textTheme: ThemeData.dark().textTheme.apply(
              bodyColor: _text,
              displayColor: _text,
            ),
      ),
      home: const HomePage(),
    );
  }
}

Future<void> _open(String url) async {
  // Relative links (like cv.pdf) resolve against the site's own address.
  final uri = Uri.base.resolve(url);
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _keys = {
    'Work': GlobalKey(),
    'Experience': GlobalKey(),
    'Skills': GlobalKey(),
    'Contact': GlobalKey(),
  };

  void _go(String section) {
    final ctx = _keys[section]?.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(builder: (context, c) {
        final wide = c.maxWidth >= 900;
        return CustomScrollView(slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: _bg.withValues(alpha: 0.92),
            surfaceTintColor: Colors.transparent,
            titleSpacing: 24,
            title: const _Logo(),
            actions: [
              if (wide)
                for (final s in _keys.keys)
                  TextButton(
                    onPressed: () => _go(s),
                    child: Text(s, style: const TextStyle(color: _muted)),
                  ),
              Padding(
                padding: const EdgeInsets.only(right: 20, left: 8),
                child: FilledButton(
                  onPressed: () => _open(Profile.cvUrl),
                  child: const Text('Download CV'),
                ),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: _Page(children: [
              _Hero(wide: wide, onWork: () => _go('Work'), onContact: () => _go('Contact')),
              const SizedBox(height: 40),
              _Stats(wide: wide),
              const SizedBox(height: 72),
              _Section(key: _keys['Work'], title: 'Featured work', child: _Featured(wide: wide)),
              const SizedBox(height: 56),
              _Section(
                title: 'Live on the stores',
                subtitle: 'Client apps I build, maintain and release.',
                child: _Grid(projects: storeApps, wide: wide),
              ),
              const SizedBox(height: 56),
              _Section(title: 'More projects', child: _Grid(projects: otherProjects, wide: wide)),
              const SizedBox(height: 72),
              _Section(key: _keys['Experience'], title: 'Experience', child: const _Experience()),
              const SizedBox(height: 72),
              _Section(key: _keys['Skills'], title: 'Skills', child: const _Skills()),
              const SizedBox(height: 72),
              _Contact(key: _keys['Contact']),
              const SizedBox(height: 40),
            ]),
          ),
        ]);
      }),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(
        width: 34,
        height: 34,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: const LinearGradient(colors: [_accent, _accent2]),
        ),
        child: const Text('AN',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: Colors.white)),
      ),
      const SizedBox(width: 10),
      const Text(Profile.name, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
    ]);
  }
}

class _Page extends StatelessWidget {
  const _Page({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1120),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.wide, required this.onWork, required this.onContact});
  final bool wide;
  final VoidCallback onWork;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final text = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: _accent2.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: _accent2.withValues(alpha: 0.35)),
        ),
        child: const Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.circle, size: 8, color: _accent2),
          SizedBox(width: 8),
          Text('Open to new opportunities', style: TextStyle(color: _accent2, fontSize: 13)),
        ]),
      ),
      const SizedBox(height: 20),
      Text(Profile.title,
          style: TextStyle(
              fontSize: wide ? 56 : 38, fontWeight: FontWeight.w800, height: 1.05, letterSpacing: -1)),
      const SizedBox(height: 18),
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 620),
        child: Text(Profile.headline,
            style: TextStyle(fontSize: wide ? 19 : 16, color: _muted, height: 1.5)),
      ),
      const SizedBox(height: 10),
      const Text(Profile.location, style: TextStyle(color: _muted, fontSize: 14)),
      const SizedBox(height: 28),
      Wrap(spacing: 12, runSpacing: 12, children: [
        FilledButton.icon(
          onPressed: onWork,
          icon: const Icon(Icons.arrow_downward, size: 18),
          label: const Text('See my work'),
        ),
        OutlinedButton.icon(
          onPressed: onContact,
          icon: const Icon(Icons.mail_outline, size: 18),
          label: const Text('Contact me'),
        ),
      ]),
    ]);

    final phone = _PhoneFrame(asset: featured.shots.first.asset, width: 250);

    return Padding(
      padding: EdgeInsets.only(top: wide ? 72 : 32),
      child: wide
          ? Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
              Expanded(child: text),
              const SizedBox(width: 40),
              phone,
            ])
          : text,
    );
  }
}

class _Stats extends StatelessWidget {
  const _Stats({required this.wide});
  final bool wide;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: [
        for (final s in stats)
          Container(
            width: wide ? 250 : (MediaQuery.sizeOf(context).width - 64) / 2,
            padding: const EdgeInsets.all(20),
            decoration: _card(),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(s.value, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: _accent)),
              const SizedBox(height: 4),
              Text(s.label, style: const TextStyle(color: _muted)),
            ]),
          ),
      ],
    );
  }
}

BoxDecoration _card() => BoxDecoration(
      color: _surface,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: _line),
    );

class _Section extends StatelessWidget {
  const _Section({super.key, required this.title, this.subtitle, required this.child});
  final String title;
  final String? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
      if (subtitle != null) ...[
        const SizedBox(height: 6),
        Text(subtitle!, style: const TextStyle(color: _muted, fontSize: 16)),
      ],
      const SizedBox(height: 24),
      child,
    ]);
  }
}

class _Featured extends StatelessWidget {
  const _Featured({required this.wide});
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final p = featured;
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: _card(),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(p.name, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
        const SizedBox(height: 4),
        Text(p.kind, style: const TextStyle(color: _accent2, fontWeight: FontWeight.w600)),
        const SizedBox(height: 14),
        Text(p.summary, style: const TextStyle(color: _muted, fontSize: 16, height: 1.5)),
        const SizedBox(height: 22),
        SizedBox(
          height: 500,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: p.shots.length,
            separatorBuilder: (_, __) => const SizedBox(width: 18),
            itemBuilder: (_, i) => Column(children: [
              _PhoneFrame(asset: p.shots[i].asset, width: 210),
              const SizedBox(height: 10),
              Text(p.shots[i].caption, style: const TextStyle(color: _muted, fontSize: 13)),
            ]),
          ),
        ),
        const SizedBox(height: 22),
        for (final h in p.highlights) _Bullet(h),
        const SizedBox(height: 16),
        _Tags(p.stack),
        if (p.link != null) ...[
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: () => _open(p.link!),
            icon: const Icon(Icons.open_in_new, size: 18),
            label: Text(p.linkLabel ?? 'Open'),
          ),
        ],
      ]),
    );
  }
}

class _PhoneFrame extends StatelessWidget {
  const _PhoneFrame({required this.asset, required this.width});
  final String asset;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFF05070F),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: _line, width: 1.5),
        boxShadow: [
          BoxShadow(color: _accent.withValues(alpha: 0.18), blurRadius: 40, offset: const Offset(0, 16)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Image.asset(asset, fit: BoxFit.cover, filterQuality: FilterQuality.medium),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Padding(
          padding: EdgeInsets.only(top: 7, right: 10),
          child: Icon(Icons.circle, size: 7, color: _accent),
        ),
        Expanded(child: Text(text, style: const TextStyle(height: 1.5, fontSize: 15))),
      ]),
    );
  }
}

class _Tags extends StatelessWidget {
  const _Tags(this.tags);
  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    return Wrap(spacing: 8, runSpacing: 8, children: [
      for (final t in tags)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: _accent.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(t, style: const TextStyle(fontSize: 12.5, color: Color(0xFFB9C8FF))),
        ),
    ]);
  }
}

class _Grid extends StatelessWidget {
  const _Grid({required this.projects, required this.wide});
  final List<Project> projects;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final cols = c.maxWidth >= 900 ? 3 : (c.maxWidth >= 560 ? 2 : 1);
      final w = (c.maxWidth - (cols - 1) * 16) / cols;
      return Wrap(spacing: 16, runSpacing: 16, children: [
        for (final p in projects) SizedBox(width: w, child: _ProjectCard(p)),
      ]);
    });
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard(this.p);
  final Project p;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: _card(),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(p.name, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text(p.kind, style: const TextStyle(color: _accent2, fontSize: 13, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        Text(p.summary, style: const TextStyle(color: _muted, height: 1.45)),
        const SizedBox(height: 12),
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
    );
  }
}

class _Experience extends StatelessWidget {
  const _Experience();

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      for (final j in jobs)
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(24),
          decoration: _card(),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 16,
              runSpacing: 4,
              children: [
                Text(j.role, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700)),
                Text(j.period, style: const TextStyle(color: _muted)),
              ],
            ),
            const SizedBox(height: 4),
            Text(j.company, style: const TextStyle(color: _accent2, fontWeight: FontWeight.w600)),
            const SizedBox(height: 14),
            for (final p in j.points) _Bullet(p),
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
      final cols = c.maxWidth >= 900 ? 3 : (c.maxWidth >= 560 ? 2 : 1);
      final w = (c.maxWidth - (cols - 1) * 16) / cols;
      return Wrap(spacing: 16, runSpacing: 16, children: [
        for (final e in skillGroups.entries)
          Container(
            width: w,
            padding: const EdgeInsets.all(20),
            decoration: _card(),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(e.key, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
              const SizedBox(height: 12),
              _Tags(e.value),
            ]),
          ),
      ]);
    });
  }
}

class _Contact extends StatelessWidget {
  const _Contact({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(36),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: [_accent.withValues(alpha: 0.22), _accent2.withValues(alpha: 0.14)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: _line),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text("Let's build something", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        const Text('Open to senior Flutter roles, remote or in Cairo.',
            style: TextStyle(color: _muted, fontSize: 16)),
        const SizedBox(height: 22),
        Wrap(spacing: 12, runSpacing: 12, children: [
          FilledButton.icon(
            onPressed: () => _open('mailto:${Profile.email}'),
            icon: const Icon(Icons.mail_outline, size: 18),
            label: const Text(Profile.email),
          ),
          OutlinedButton.icon(
            onPressed: () => _open(Profile.linkedin),
            icon: const Icon(Icons.work_outline, size: 18),
            label: const Text('LinkedIn'),
          ),
          OutlinedButton.icon(
            onPressed: () => _open(Profile.github),
            icon: const Icon(Icons.code, size: 18),
            label: const Text('GitHub'),
          ),
        ]),
        const SizedBox(height: 28),
        Text('© ${DateTime.now().year} ${Profile.name} · Built with Flutter Web',
            style: const TextStyle(color: _muted, fontSize: 13)),
      ]),
    );
  }
}
