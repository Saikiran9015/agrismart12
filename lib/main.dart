import 'dart:ui';

import 'package:flutter/material.dart';

void main() {
  runApp(const CyberShieldApp());
}

class CyberShieldApp extends StatelessWidget {
  const CyberShieldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CyberShield',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF07162E),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2CD5FF),
          brightness: Brightness.dark,
        ),
        fontFamily: 'SF Pro Display',
      ),
      home: const SecurityShell(),
    );
  }
}

class SecurityShell extends StatefulWidget {
  const SecurityShell({super.key});

  @override
  State<SecurityShell> createState() => _SecurityShellState();
}

class _SecurityShellState extends State<SecurityShell> {
  int _currentIndex = 1;

  static const _tabs = [
    _NavItem('Home', Icons.home_rounded),
    _NavItem('Scan', Icons.check_circle_rounded),
    _NavItem('VPN', Icons.shield_moon_rounded),
    _NavItem('Settings', Icons.settings_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomeDashboardPage(),
      const SecurityScanPage(),
      const VpnPage(),
      const SettingsPlaceholderPage(),
    ];

    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: AppBackdrop()),
          SafeArea(child: pages[_currentIndex]),
        ],
      ),
      bottomNavigationBar: FrostedBottomBar(
        currentIndex: _currentIndex,
        items: _tabs,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}

class AppBackdrop extends StatelessWidget {
  const AppBackdrop({super.key});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF0C2348), Color(0xFF061224), Color(0xFF050B18)],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: -120,
            left: -40,
            child: _glow(260, const Color(0xFF2B9DFF).withOpacity(.22)),
          ),
          Positioned(
            top: 180,
            right: -80,
            child: _glow(220, const Color(0xFF00E1FF).withOpacity(.12)),
          ),
          Positioned(
            bottom: -100,
            left: -20,
            child: _glow(260, const Color(0xFF1B4EFF).withOpacity(.18)),
          ),
          CustomPaint(painter: GridPainter()),
        ],
      ),
    );
  }

  Widget _glow(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color, Colors.transparent]),
      ),
    );
  }
}

class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = Colors.white.withOpacity(.05)
      ..strokeWidth = 1;
    const spacing = 28.0;

    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }

    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class HomeDashboardPage extends StatelessWidget {
  const HomeDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 120),
      children: const [
        HeaderBar(title: 'Welcome, Anna!', trailingIcon: Icons.hexagon_outlined),
        SizedBox(height: 18),
        HeroShieldCard(
          accent: Color(0xFF41D6FF),
          statusLabel: 'Your Security Score:',
          statusValue: '85 Strong',
          icon: Icons.lock,
        ),
        SizedBox(height: 24),
        SectionTitle('Security Overview'),
        SizedBox(height: 14),
        StatusTile(
          icon: Icons.warning_amber_rounded,
          iconColor: Color(0xFFFFA24D),
          title: 'Alerts',
          subtitle: '2 New Alerts',
        ),
        SizedBox(height: 12),
        StatusTile(
          icon: Icons.wifi_rounded,
          iconColor: Color(0xFF63F1CB),
          title: 'Network Status',
          subtitle: 'Secure connection',
        ),
        SizedBox(height: 12),
        StatusTile(
          icon: Icons.manage_search_rounded,
          iconColor: Color(0xFF72A7FF),
          title: 'Data Breach Check',
          subtitle: '1',
        ),
      ],
    );
  }
}

class SecurityScanPage extends StatelessWidget {
  const SecurityScanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
      children: const [
        HeaderBar(title: 'Security Scan', leadingIcon: Icons.chevron_left_rounded),
        SizedBox(height: 18),
        HeroShieldCard(
          accent: Color(0xFF45B7FF),
          statusLabel: 'Scanning Your Device...',
          statusValue: '87%',
          icon: Icons.shield_outlined,
          circularProgress: true,
        ),
        SizedBox(height: 22),
        ScanTile(
          icon: Icons.search_rounded,
          title: 'Scanning Apps',
          trailing: '134',
        ),
        SizedBox(height: 12),
        ScanTile(
          icon: Icons.security_rounded,
          title: 'Checking for Vulnerabilities',
          trailing: '8',
          caption: 'Found vulnerabilities',
        ),
        SizedBox(height: 12),
        ScanTile(
          icon: Icons.travel_explore_rounded,
          title: 'Examining Data Breaches',
          trailing: '1',
        ),
        SizedBox(height: 26),
        WideActionButton(label: 'Cancel'),
      ],
    );
  }
}

class VpnPage extends StatelessWidget {
  const VpnPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
      children: const [
        HeaderBar(title: 'VPN', leadingIcon: Icons.chevron_left_rounded),
        SizedBox(height: 18),
        HeroShieldCard(
          accent: Color(0xFF69FFB2),
          statusLabel: 'VPN Connected',
          statusValue: 'Your connection is secure.',
          icon: Icons.power_settings_new_rounded,
        ),
        SizedBox(height: 22),
        LocationCard(),
        SizedBox(height: 16),
        WideActionButton(label: 'Change Location', outlined: true),
        SizedBox(height: 18),
        DataStatsCard(),
      ],
    );
  }
}

class SettingsPlaceholderPage extends StatelessWidget {
  const SettingsPlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: FrostCard(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.settings_suggest_rounded, size: 52, color: Color(0xFF93B7FF)),
              SizedBox(height: 16),
              Text('Settings', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
              SizedBox(height: 8),
              Text(
                'This placeholder screen keeps the navigation complete while matching the same cyber dashboard style.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFFA8B7D6), height: 1.45),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HeaderBar extends StatelessWidget {
  const HeaderBar({
    required this.title,
    this.leadingIcon,
    this.trailingIcon,
    super.key,
  });

  final String title;
  final IconData? leadingIcon;
  final IconData? trailingIcon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (leadingIcon != null) ...[
          Icon(leadingIcon, size: 30, color: Colors.white.withOpacity(.92)),
          const SizedBox(width: 8),
        ],
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              letterSpacing: .2,
            ),
          ),
        ),
        if (trailingIcon != null)
          Icon(trailingIcon, size: 28, color: Colors.white.withOpacity(.78)),
      ],
    );
  }
}

class HeroShieldCard extends StatelessWidget {
  const HeroShieldCard({
    required this.accent,
    required this.statusLabel,
    required this.statusValue,
    required this.icon,
    this.circularProgress = false,
    super.key,
  });

  final Color accent;
  final String statusLabel;
  final String statusValue;
  final IconData icon;
  final bool circularProgress;

  @override
  Widget build(BuildContext context) {
    final valueIsPercent = statusValue.contains('%');

    return FrostCard(
      padding: const EdgeInsets.fromLTRB(24, 26, 24, 24),
      child: Column(
        children: [
          SizedBox(
            height: 240,
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (circularProgress)
                    SizedBox(
                      width: 220,
                      height: 220,
                      child: CircularProgressIndicator(
                        value: .87,
                        strokeWidth: 8,
                        backgroundColor: Colors.white.withOpacity(.1),
                        color: accent,
                      ),
                    ),
                  Container(
                    width: 160,
                    height: 180,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [accent.withOpacity(.28), accent.withOpacity(.06)],
                      ),
                      borderRadius: BorderRadius.circular(36),
                      border: Border.all(color: accent.withOpacity(.75), width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: accent.withOpacity(.35),
                          blurRadius: 40,
                          spreadRadius: 6,
                        ),
                      ],
                    ),
                    child: Icon(icon, size: 72, color: accent),
                  ),
                  if (valueIsPercent)
                    Text(
                      statusValue,
                      style: const TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                ],
              ),
            ),
          ),
          Text(
            statusLabel,
            style: TextStyle(
              fontSize: 18,
              color: Colors.white.withOpacity(.92),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          if (!valueIsPercent)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.verified_user_rounded, color: accent, size: 22),
                const SizedBox(width: 8),
                Text(
                  statusValue,
                  style: TextStyle(
                    fontSize: 18,
                    color: accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            )
          else
            const SizedBox(height: 2),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class StatusTile extends StatelessWidget {
  const StatusTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    super.key,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return FrostCard(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 30),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 16,
              color: subtitle.contains('Secure')
                  ? const Color(0xFF63F1CB)
                  : Colors.white.withOpacity(.88),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 8),
          Icon(Icons.chevron_right_rounded, color: Colors.white.withOpacity(.45)),
        ],
      ),
    );
  }
}

class ScanTile extends StatelessWidget {
  const ScanTile({
    required this.icon,
    required this.title,
    required this.trailing,
    this.caption,
    super.key,
  });

  final IconData icon;
  final String title;
  final String trailing;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    return FrostCard(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: const Color(0xFF12294F),
            ),
            child: Icon(icon, color: const Color(0xFF73C7FF), size: 30),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                if (caption != null)
                  Text(
                    caption!,
                    style: const TextStyle(color: Color(0xFF7D91B2), fontSize: 13),
                  ),
              ],
            ),
          ),
          Text(trailing, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class LocationCard extends StatelessWidget {
  const LocationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const FrostCard(
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      child: Row(
        children: [
          Text('🇺🇸', style: TextStyle(fontSize: 28)),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('New York, United States', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                SizedBox(height: 6),
                Text('192.168.8.4', style: TextStyle(color: Color(0xFFA2B2D3), fontSize: 15)),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: Color(0xFF879AC0)),
        ],
      ),
    );
  }
}

class DataStatsCard extends StatelessWidget {
  const DataStatsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return FrostCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Data Encrypted',
                style: TextStyle(
                  color: Colors.white.withOpacity(.92),
                  fontWeight: FontWeight.w600,
                  fontSize: 17,
                ),
              ),
              const SizedBox(width: 6),
              Icon(Icons.help_outline_rounded, size: 18, color: Colors.white.withOpacity(.54)),
              const Spacer(),
              const Icon(Icons.arrow_upward_rounded, size: 16, color: Color(0xFF3AC8FF)),
              const SizedBox(width: 6),
              const Text('1.56 GB', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Text(
                'Duration 00:25:30',
                style: TextStyle(color: Colors.white.withOpacity(.7), fontSize: 16),
              ),
              const Spacer(),
              const Icon(Icons.add, size: 18, color: Color(0xFF3AC8FF)),
              const SizedBox(width: 6),
              const Text('7.82 GB', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }
}

class WideActionButton extends StatelessWidget {
  const WideActionButton({
    required this.label,
    this.outlined = false,
    super.key,
  });

  final String label;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: outlined
            ? null
            : const LinearGradient(colors: [Color(0xFF314768), Color(0xFF25395C)]),
        border: Border.all(color: Colors.white.withOpacity(.1)),
        color: outlined ? const Color(0xFF213657).withOpacity(.45) : null,
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
      ),
    );
  }
}

class FrostedBottomBar extends StatelessWidget {
  const FrostedBottomBar({
    required this.currentIndex,
    required this.items,
    required this.onTap,
    super.key,
  });

  final int currentIndex;
  final List<_NavItem> items;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          height: 92,
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 18),
          decoration: BoxDecoration(
            color: const Color(0xFF0E1D39).withOpacity(.82),
            border: Border(top: BorderSide(color: Colors.white.withOpacity(.08))),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final item = items[index];
              final isSelected = currentIndex == index;
              final color = isSelected ? const Color(0xFF42C9FF) : const Color(0xFF93A7CB);
              return Expanded(
                child: InkWell(
                  onTap: () => onTap(index),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(item.icon, color: color, size: 28),
                      const SizedBox(height: 4),
                      Text(
                        item.label,
                        style: TextStyle(
                          color: color,
                          fontSize: 15,
                          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                    ],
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

class FrostCard extends StatelessWidget {
  const FrostCard({required this.child, this.padding, super.key});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withOpacity(.08)),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFF162A4B).withOpacity(.88),
                const Color(0xFF0D1D39).withOpacity(.76),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.18),
                blurRadius: 30,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class _NavItem {
  const _NavItem(this.label, this.icon);

  final String label;
  final IconData icon;
}
