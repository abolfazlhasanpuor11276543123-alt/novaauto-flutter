import 'dart:ui';
import 'package:flutter/material.dart';

void main() => runApp(const NovaautoApp());

class NovaautoApp extends StatefulWidget {
  const NovaautoApp({super.key});
  @override
  State<NovaautoApp> createState() => _NovaautoAppState();
}

class _NovaautoAppState extends State<NovaautoApp> {
  ThemeMode mode = ThemeMode.dark;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Novaauto',
      themeMode: mode,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      home: NovaShell(
        onThemeChanged: () => setState(() {
          mode = mode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
        }),
        isDark: mode == ThemeMode.dark,
      ),
    );
  }

  ThemeData _theme(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: dark ? const Color(0xFF090B12) : const Color(0xFFF3F5FA),
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF8C7BFF),
        brightness: brightness,
        surface: dark ? const Color(0xFF141824) : Colors.white,
      ),
      fontFamily: 'Roboto',
    );
  }
}

class NovaShell extends StatefulWidget {
  final VoidCallback onThemeChanged;
  final bool isDark;
  const NovaShell({super.key, required this.onThemeChanged, required this.isDark});

  @override
  State<NovaShell> createState() => _NovaShellState();
}

class _NovaShellState extends State<NovaShell> {
  int index = 0;
  final pages = const [
    DashboardPage(),
    InboxPage(),
    ContentPage(),
    AutomationPage(),
    HealthPage(),
  ];
  final titles = ['Overview', 'Inbox', 'Content', 'Automation', 'Account health'];

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          Positioned(top: -110, right: -80, child: _orb(const Color(0xFF765BFF), 270)),
          Positioned(bottom: 100, left: -130, child: _orb(const Color(0xFF21C8C8), 260)),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                  child: Row(
                    children: [
                      Container(
                        height: 42, width: 42,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          gradient: const LinearGradient(colors: [Color(0xFF9B83FF), Color(0xFF4CCED0)]),
                        ),
                        child: const Icon(Icons.auto_awesome_rounded, color: Colors.white),
                      ),
                      const SizedBox(width: 11),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('NOVAUTO', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2.2, fontSize: 15)),
                          Text('Instagram workspace', style: TextStyle(fontSize: 11, color: Colors.grey)),
                        ],
                      ),
                      const Spacer(),
                      IconButton(
                        tooltip: 'Toggle theme',
                        onPressed: widget.onThemeChanged,
                        icon: Icon(widget.isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
                      ),
                      const CircleAvatar(
                        radius: 19,
                        backgroundColor: Color(0xFF292D3D),
                        child: Icon(Icons.person_rounded, color: Colors.white, size: 20),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 280),
                    switchInCurve: Curves.easeOutCubic,
                    child: KeyedSubtree(key: ValueKey(index), child: pages[index]),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 18, right: 18, bottom: 22,
            child: _GlassNav(
              selected: index,
              dark: dark,
              onSelect: (v) => setState(() => index = v),
            ),
          ),
        ],
      ),
    );
  }

  Widget _orb(Color color, double size) => Container(
    width: size, height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      boxShadow: [BoxShadow(color: color.withOpacity(.22), blurRadius: 100, spreadRadius: 35)],
    ),
  );
}

class _GlassNav extends StatelessWidget {
  final int selected;
  final bool dark;
  final ValueChanged<int> onSelect;
  const _GlassNav({required this.selected, required this.dark, required this.onSelect});

  static const items = [
    (Icons.grid_view_rounded, 'Home'),
    (Icons.forum_rounded, 'Inbox'),
    (Icons.video_library_rounded, 'Content'),
    (Icons.bolt_rounded, 'Auto'),
    (Icons.health_and_safety_rounded, 'Health'),
  ];

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: (dark ? const Color(0xFF202638) : Colors.white).withOpacity(.62),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: dark ? Colors.white.withOpacity(.13) : Colors.white.withOpacity(.9)),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(dark ? .22 : .08), blurRadius: 28, offset: const Offset(0, 10))],
          ),
          child: Row(
            children: List.generate(items.length, (i) {
              final active = selected == i;
              return Expanded(
                child: GestureDetector(
                  onTap: () => onSelect(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 260),
                    curve: Curves.easeOutBack,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(21),
                      gradient: active ? const LinearGradient(colors: [Color(0xFF8C79FF), Color(0xFF5CCDD0)]) : null,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(items[i].$1, size: 20, color: active ? Colors.white : (dark ? Colors.white70 : Colors.black54)),
                        const SizedBox(height: 3),
                        Text(items[i].$2, style: TextStyle(fontSize: 9, fontWeight: active ? FontWeight.w800 : FontWeight.w500, color: active ? Colors.white : (dark ? Colors.white70 : Colors.black54))),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class PageFrame extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String subtitle;
  final Widget child;
  const PageFrame({super.key, required this.eyebrow, required this.title, required this.subtitle, required this.child});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 122),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(eyebrow.toUpperCase(), style: const TextStyle(fontSize: 10, letterSpacing: 2, color: Color(0xFF9C8CFF), fontWeight: FontWeight.w800)),
        const SizedBox(height: 7),
        Text(title, style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w900, letterSpacing: -.7)),
        const SizedBox(height: 5),
        Text(subtitle, style: TextStyle(fontSize: 12, color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(.7))),
        const SizedBox(height: 22),
        child,
      ]),
    );
  }
}

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final double radius;
  const GlassCard({super.key, required this.child, this.padding = const EdgeInsets.all(16), this.radius = 22});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: (dark ? const Color(0xFF1A2030) : Colors.white).withOpacity(dark ? .72 : .76),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: dark ? Colors.white.withOpacity(.09) : const Color(0xFFDCE1ED)),
          ),
          child: child,
        ),
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(
    eyebrow: 'Tuesday, December 2',
    title: 'Good evening 👋',
    subtitle: 'Here is what is happening with your Instagram workspace.',
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      GlassCard(
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const CircleAvatar(radius: 21, backgroundColor: Color(0xFF453A72), child: Icon(Icons.camera_alt_rounded, color: Colors.white)),
            const SizedBox(width: 11),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('@novaauto.demo', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
              Text('Instagram business account', style: TextStyle(fontSize: 10, color: Colors.grey)),
            ])),
            Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: const Color(0xFF32C995).withOpacity(.14), borderRadius: BorderRadius.circular(20)), child: const Row(children: [Icon(Icons.circle, size: 7, color: Color(0xFF32C995)), SizedBox(width: 5), Text('Demo connected', style: TextStyle(fontSize: 9, color: Color(0xFF32C995), fontWeight: FontWeight.w800))])),
          ]),
          const SizedBox(height: 18),
          const Text('Workspace performance', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
          const SizedBox(height: 12),
          const Row(children: [
            Expanded(child: _Metric(value: '2.4k', label: 'Reach', delta: '+12.8%')),
            Expanded(child: _Metric(value: '186', label: 'Messages', delta: '+8.2%')),
            Expanded(child: _Metric(value: '42', label: 'Leads', delta: '+16.4%')),
          ]),
        ]),
      ),
      const SizedBox(height: 15),
      const Row(children: [
        Expanded(child: _MiniStat(icon: Icons.mark_chat_unread_rounded, title: 'Unread inbox', value: '18', color: Color(0xFF8D7CFF))),
        SizedBox(width: 10),
        Expanded(child: _MiniStat(icon: Icons.bolt_rounded, title: 'Active flows', value: '06', color: Color(0xFF4BCBC8))),
      ]),
      const SizedBox(height: 22),
      const _SectionTitle('Recent activity', trailing: 'View all'),
      const SizedBox(height: 10),
      const GlassCard(child: Column(children: [
        _Activity(icon: Icons.chat_bubble_rounded, color: Color(0xFF8C7BFF), title: 'New DM received', detail: 'A new message arrived · 4 min ago'),
        Divider(height: 22),
        _Activity(icon: Icons.auto_awesome_rounded, color: Color(0xFF42C9BE), title: 'Auto-reply completed', detail: 'Welcome flow · 12 min ago'),
        Divider(height: 22),
        _Activity(icon: Icons.warning_amber_rounded, color: Color(0xFFFFB45C), title: 'Story mention detected', detail: 'Needs your review · 28 min ago'),
      ])),
      const SizedBox(height: 22),
      const _SectionTitle('Quick actions'),
      const SizedBox(height: 10),
      Row(children: [
        Expanded(child: _QuickAction(icon: Icons.add_comment_rounded, label: 'New reply', onTap: () => _toast(context, 'Demo: compose reply'))),
        const SizedBox(width: 9),
        Expanded(child: _QuickAction(icon: Icons.add_box_rounded, label: 'Create post', onTap: () => _toast(context, 'Demo: create post'))),
        const SizedBox(width: 9),
        Expanded(child: _QuickAction(icon: Icons.bolt_rounded, label: 'New flow', onTap: () => _toast(context, 'Demo: create automation'))),
      ]),
    ]),
  );
}

class InboxPage extends StatelessWidget {
  const InboxPage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(
    eyebrow: 'Conversations',
    title: 'Your inbox',
    subtitle: 'Keep every conversation moving.',
    child: Column(children: [
      GlassCard(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4), child: const Row(children: [Icon(Icons.search_rounded, color: Colors.grey), SizedBox(width: 9), Expanded(child: TextField(decoration: InputDecoration(hintText: 'Search conversations', border: InputBorder.none, hintStyle: TextStyle(fontSize: 12))))])),
      const SizedBox(height: 13),
      Row(children: [
        _FilterChip('All', true), const SizedBox(width: 7), _FilterChip('Unread 18', false), const SizedBox(width: 7), _FilterChip('Assigned', false),
      ]),
      const SizedBox(height: 12),
      const _Conversation(name: 'Mia Johnson', handle: '@mia.j', message: 'Hi! Can you share the pricing details?', time: '2m', unread: true, color: Color(0xFFB88CFF)),
      const _Conversation(name: 'Daniel Smith', handle: '@dan.smith', message: 'Thanks, that helps a lot!', time: '18m', unread: true, color: Color(0xFF53C8C0)),
      const _Conversation(name: 'Sofia Williams', handle: '@sofia.w', message: 'I would love to book a call.', time: '1h', unread: false, color: Color(0xFFFFB46D)),
      const _Conversation(name: 'Noah Brown', handle: '@noah.b', message: 'Is this available in another color?', time: '3h', unread: false, color: Color(0xFF719CFB)),
      const _Conversation(name: 'Ava Martinez', handle: '@ava.m', message: 'Just sent you the details.', time: '5h', unread: false, color: Color(0xFFE88BB4)),
    ]),
  );
}

class ContentPage extends StatelessWidget {
  const ContentPage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(
    eyebrow: 'Publishing studio',
    title: 'Content',
    subtitle: 'Plan, prepare and review your Instagram content.',
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      GlassCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [const Expanded(child: Text('Content calendar', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14))), TextButton(onPressed: () => _toast(context, 'Demo calendar'), child: const Text('Open calendar', style: TextStyle(fontSize: 10)))]),
        const SizedBox(height: 8),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: List.generate(7, (i) {
          final day = ['M','T','W','T','F','S','S'][i];
          return Container(width: 36, padding: const EdgeInsets.symmetric(vertical: 9), decoration: BoxDecoration(color: i == 2 ? const Color(0xFF8C7BFF) : Colors.transparent, borderRadius: BorderRadius.circular(14)), child: Column(children: [Text(day, style: TextStyle(fontSize: 9, color: i == 2 ? Colors.white : Colors.grey)), const SizedBox(height: 7), Text('${1+i}', style: TextStyle(fontWeight: FontWeight.w800, color: i == 2 ? Colors.white : null))]));
        })),
      ])),
      const SizedBox(height: 18),
      const _SectionTitle('Scheduled & drafts', trailing: 'See all'),
      const SizedBox(height: 10),
      const _ContentTile(icon: Icons.movie_creation_outlined, type: 'REEL', title: 'Behind the scenes', status: 'Scheduled · 6:30 PM', color: Color(0xFF8D7CFF)),
      const _ContentTile(icon: Icons.photo_library_outlined, type: 'CAROUSEL', title: 'Product highlights', status: 'Draft · 5 slides', color: Color(0xFF4BCBC8)),
      const _ContentTile(icon: Icons.photo_outlined, type: 'POST', title: 'December announcement', status: 'Needs review', color: Color(0xFFFFB46D)),
      const SizedBox(height: 12),
      SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: () => _toast(context, 'Demo: new content composer'), icon: const Icon(Icons.add_rounded), label: const Text('Create content'))),
    ]),
  );
}

class AutomationPage extends StatelessWidget {
  const AutomationPage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(
    eyebrow: 'Smart workflows',
    title: 'Automation',
    subtitle: 'Build reliable experiences that respond while you focus.',
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      GlassCard(child: Row(children: [
        Container(width: 46, height: 46, decoration: BoxDecoration(color: const Color(0xFF8C7BFF).withOpacity(.16), borderRadius: BorderRadius.circular(15)), child: const Icon(Icons.bolt_rounded, color: Color(0xFF9B8BFF), size: 25)),
        const SizedBox(width: 12),
        const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Automation overview', style: TextStyle(fontWeight: FontWeight.w800)), Text('6 active · 2 paused', style: TextStyle(color: Colors.grey, fontSize: 10))])),
        const Text('75%', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
      ])),
      const SizedBox(height: 19),
      const _SectionTitle('Your workflows'),
      const SizedBox(height: 10),
      _FlowTile(title: 'Welcome new followers', trigger: 'New follower', runs: '128 runs this week', active: true, icon: Icons.waving_hand_rounded, onChanged: (v) => _toast(context, 'Demo toggle: $v')),
      _FlowTile(title: 'DM keyword: PRICE', trigger: 'Keyword detected', runs: '64 runs this week', active: true, icon: Icons.key_rounded, onChanged: (v) => _toast(context, 'Demo toggle: $v')),
      _FlowTile(title: 'Story mention response', trigger: 'Story mention', runs: '21 runs this week', active: false, icon: Icons.alternate_email_rounded, onChanged: (v) => _toast(context, 'Demo toggle: $v')),
      _FlowTile(title: 'Comment to DM', trigger: 'Post comment', runs: '86 runs this week', active: true, icon: Icons.forum_outlined, onChanged: (v) => _toast(context, 'Demo toggle: $v')),
      const SizedBox(height: 12),
      SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: () => _toast(context, 'Demo: automation builder'), icon: const Icon(Icons.add_rounded), label: const Text('Build automation'))),
    ]),
  );
}

class HealthPage extends StatelessWidget {
  const HealthPage({super.key});
  @override
  Widget build(BuildContext context) => PageFrame(
    eyebrow: 'Monitoring',
    title: 'Account health',
    subtitle: 'Stay informed about connection and automation risks.',
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      GlassCard(child: Row(children: [
        Container(width: 52, height: 52, decoration: BoxDecoration(color: const Color(0xFF35C995).withOpacity(.14), shape: BoxShape.circle), child: const Icon(Icons.shield_rounded, color: Color(0xFF35C995), size: 28)),
        const SizedBox(width: 13),
        const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('All systems look good', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)), SizedBox(height: 3), Text('Demo s
