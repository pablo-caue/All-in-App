import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_radius.dart';
import '../../app/theme/app_spacing.dart';

class AppCard extends StatefulWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.onTap,
    this.highlight = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final bool highlight;

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (widget.onTap == null || _pressed == value) return;
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.palette;
    final radius = widget.highlight ? AppRadius.xl : AppRadius.large;
    final card = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: widget.padding,
      decoration: BoxDecoration(
        color: widget.highlight ? colors.surfaceElevated : colors.surface,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: widget.highlight
              ? colors.gold.withValues(alpha: 0.42)
              : colors.border.withValues(alpha: 0.86),
        ),
        boxShadow: [
          BoxShadow(
            color: colors.ink.withValues(alpha: widget.highlight ? 0.18 : 0.10),
            blurRadius: widget.highlight ? 34 : 24,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: widget.child,
    );
    if (widget.onTap == null) return card;
    return Listener(
      onPointerDown: (_) => _setPressed(true),
      onPointerUp: (_) => _setPressed(false),
      onPointerCancel: (_) => _setPressed(false),
      child: AnimatedScale(
        scale: _pressed ? 0.985 : 1,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOutCubic,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(radius),
            onTap: widget.onTap,
            child: card,
          ),
        ),
      ),
    );
  }
}
