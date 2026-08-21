import 'package:flutter/material.dart';

class MainBottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const MainBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        height: 92,
        padding: const EdgeInsets.fromLTRB(18, 0, 18, 8),
        color: Colors.transparent,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.bottomCenter,
          children: [
            // =====================================================
            // MAIN WHITE BAR
            // =====================================================
            Container(
              height: 64,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 18,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // =================================================
                  // LEFT SIDE
                  // =================================================

                  // Profile - INDEX 0
                  Expanded(
                    child: _NavItem(
                      icon: Icons.person_outline_rounded,
                      label: 'Profile',
                      selected: currentIndex == 0,
                      onTap: () => onTap(0),
                    ),
                  ),

                  // Subscription - INDEX 1
                  Expanded(
                    child: _NavItem(
                      icon: Icons.subscriptions_outlined,
                      label: 'Subscription',
                      selected: currentIndex == 1,
                      onTap: () => onTap(1),
                    ),
                  ),

                  // =================================================
                  // SPACE FOR HOME
                  // =================================================
                  const SizedBox(width: 78),

                  // =================================================
                  // RIGHT SIDE
                  // =================================================

                  // Report - INDEX 3
                  Expanded(
                    child: _NavItem(
                      icon: Icons.bar_chart_rounded,
                      label: 'Report',
                      selected: currentIndex == 3,
                      onTap: () => onTap(3),
                    ),
                  ),

                  // Support - INDEX 4
                  Expanded(
                    child: _NavItem(
                      icon: Icons.support_agent_outlined,
                      label: 'Support',
                      selected: currentIndex == 4,
                      onTap: () => onTap(4),
                    ),
                  ),
                ],
              ),
            ),

            // =====================================================
            // FLOATING HOME - INDEX 2
            // =====================================================
            Positioned(
              top: -2,
              child: _CenterHomeButton(
                selected: currentIndex == 2,
                onTap: () => onTap(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const activeColor = Colors.blue;
    const inactiveColor = Color(0xFF9A9A9A);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedScale(
        scale: selected ? 1.08 : 1.0,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutBack,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutBack,
              width: selected ? 44 : 38,
              height: selected ? 44 : 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected
                    ? activeColor.withOpacity(0.12)
                    : Colors.transparent,
              ),
              child: Icon(
                icon,
                size: selected ? 26 : 24,
                color: selected ? activeColor : inactiveColor,
              ),
            ),

            const SizedBox(height: 2),

            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                fontSize: selected ? 12 : 11,
                fontWeight:
                selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? activeColor : inactiveColor,
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(label),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CenterHomeButton extends StatefulWidget {
  final bool selected;
  final VoidCallback onTap;

  const _CenterHomeButton({
    required this.selected,
    required this.onTap,
  });

  @override
  State<_CenterHomeButton> createState() => _CenterHomeButtonState();
}

class _CenterHomeButtonState extends State<_CenterHomeButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.12,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.elasticOut,
      ),
    );
  }

  @override
  void didUpdateWidget(covariant _CenterHomeButton oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.selected != widget.selected) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF19E68C);

    return GestureDetector(
      onTap: () {
        _controller.forward(from: 0);
        widget.onTap();
      },
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutBack,
          width: 68,
          height: 68,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.14),
                blurRadius: 12,
                spreadRadius: 1,
                offset: const Offset(0, 6),
              ),
            ],
            border: Border.all(
              color: widget.selected
                  ? green.withOpacity(0.20)
                  : Colors.transparent,
              width: 2,
            ),
          ),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            transitionBuilder: (child, animation) {
              return ScaleTransition(
                scale: animation,
                child: child,
              );
            },
            child: Icon(
              Icons.home_rounded,
              key: ValueKey(widget.selected),
              size: 32,
              color: widget.selected
                  ? green
                  : const Color(0xFF888888),
            ),
          ),
        ),
      ),
    );
  }
}