import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';

enum DiuPremiumDockTab {
  home,
  symptoms,
  exams,
  menu,
}

class DiuPremiumDock extends StatelessWidget {
  const DiuPremiumDock({
    super.key,
    required this.currentTab,
    this.onMenuTap,
  });

  final DiuPremiumDockTab currentTab;
  final VoidCallback? onMenuTap;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final compact = screenWidth < 520.0;
    final radius = BorderRadius.circular(compact ? 24.0 : 28.0);

    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(14.0, 8.0, 14.0, 14.0),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth:
                compact ? (screenWidth - 28.0).clamp(320.0, 420.0) : 460.0,
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: 18.0,
                right: 18.0,
                top: 10.0,
                child: IgnorePointer(
                  child: Container(
                    height: compact ? 18.0 : 22.0,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0x66FF9DB8),
                          Color(0x22FFFFFF),
                          Color(0x00FFFFFF),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(999.0),
                    ),
                  ),
                ),
              ),
              Container(
                height: compact ? 68.0 : 74.0,
                padding: EdgeInsets.symmetric(
                  horizontal: compact ? 8.0 : 10.0,
                  vertical: compact ? 8.0 : 10.0,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF271F32),
                      Color(0xFF1E1727),
                    ],
                  ),
                  borderRadius: radius,
                  border:
                      Border.all(color: Colors.white.withValues(alpha: 0.08)),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x220E0A1F),
                      blurRadius: 24.0,
                      offset: Offset(0.0, 14.0),
                    ),
                    BoxShadow(
                      color: Color(0x26FF7AA1),
                      blurRadius: 36.0,
                      offset: Offset(0.0, 10.0),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _DockButton(
                        icon: Icons.home_rounded,
                        label: 'Inicio',
                        active: currentTab == DiuPremiumDockTab.home,
                        compact: compact,
                        onTap: () => context.goNamed('c_main'),
                      ),
                    ),
                    Expanded(
                      child: _DockButton(
                        icon: Icons.favorite_rounded,
                        label: 'Sintomas',
                        active: currentTab == DiuPremiumDockTab.symptoms,
                        compact: compact,
                        onTap: () => context.pushNamed('z-side_sintomas'),
                      ),
                    ),
                    Expanded(
                      child: _DockButton(
                        icon: Icons.assignment_rounded,
                        label: 'Exames',
                        active: currentTab == DiuPremiumDockTab.exams,
                        compact: compact,
                        onTap: () => context.pushNamed('z-side_exames'),
                      ),
                    ),
                    Expanded(
                      child: _DockButton(
                        icon: Icons.grid_view_rounded,
                        label: 'Mais',
                        active: currentTab == DiuPremiumDockTab.menu,
                        compact: compact,
                        onTap: onMenuTap ??
                            () => context.pushNamed('z-side_saibaMais'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DockButton extends StatelessWidget {
  const _DockButton({
    required this.icon,
    required this.label,
    required this.active,
    required this.compact,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool active;
  final bool compact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = active ? const Color(0xFFFF6F93) : Colors.transparent;
    final iconColor = active ? Colors.white : const Color(0xFFE8E1F4);
    final labelColor = active ? Colors.white : const Color(0xFFC8BFD8);

    return Tooltip(
      message: label,
      child: InkWell(
        borderRadius: BorderRadius.circular(20.0),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          margin: EdgeInsets.symmetric(horizontal: compact ? 2.0 : 4.0),
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 4.0 : 6.0,
            vertical: compact ? 7.0 : 8.0,
          ),
          decoration: BoxDecoration(
            color: accent,
            borderRadius: BorderRadius.circular(compact ? 18.0 : 20.0),
            boxShadow: active
                ? const [
                    BoxShadow(
                      color: Color(0x40FF6F93),
                      blurRadius: 20.0,
                      offset: Offset(0.0, 8.0),
                    ),
                  ]
                : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedScale(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                scale: active ? 1.0 : 0.96,
                child: Icon(
                  icon,
                  color: iconColor,
                  size: compact ? 20.0 : 22.0,
                ),
              ),
              SizedBox(height: compact ? 3.0 : 4.0),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: FlutterFlowTheme.of(context).labelSmall.override(
                      fontFamily: 'Readex Pro',
                      color: labelColor,
                      letterSpacing: active ? 0.1 : 0.0,
                      fontSize: compact ? 10.0 : null,
                      fontWeight: active ? FontWeight.w700 : FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
