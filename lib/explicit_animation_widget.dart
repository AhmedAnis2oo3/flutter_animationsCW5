import 'package:flutter/material.dart';

/// EXPLICIT ANIMATION
/// Uses [AnimationController] + [CurvedAnimation] + [FadeTransition]
/// to manually control a fade-in logo effect.
/// The user can trigger the animation with a button and replay it at will.
class ExplicitAnimationWidget extends StatefulWidget {
  const ExplicitAnimationWidget({super.key});

  @override
  State<ExplicitAnimationWidget> createState() =>
      _ExplicitAnimationWidgetState();
}

class _ExplicitAnimationWidgetState extends State<ExplicitAnimationWidget>
    with SingleTickerProviderStateMixin {
  // ── Animation plumbing ──────────────────────────────────────────────────
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;

  bool _hasStarted = false;

  @override
  void initState() {
    super.initState();

    // Controller drives the animation over 12.2 seconds
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 12200),
    );

    // Opacity: 0 → 1 with an ease-in curve
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    // Subtle scale: 0.8 → 1.0 for a "materialise" feel
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _play() {
    setState(() => _hasStarted = true);
    _controller.forward(from: 0);
  }

  void _replay() {
    _controller.reverse().then((_) => _controller.forward());
  }

  // ── Build ───────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFF13131F),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1E1E30)),
      ),
      child: Column(
        children: [
          // ── Logo area ──
          SizedBox(
            height: 160,
            child: Center(
              child: _hasStarted
                  ? FadeTransition(
                      opacity: _fadeAnimation,
                      child: ScaleTransition(
                        scale: _scaleAnimation,
                        child: _LogoMark(),
                      ),
                    )
                  : _LogoMark(muted: true),
            ),
          ),

          const SizedBox(height: 12),

          // ── Status chip ──
          AnimatedBuilder(
            animation: _controller,
            builder: (_, __) {
              final pct = (_controller.value * 100).toInt();
              return Text(
                _hasStarted
                    ? (_controller.isAnimating
                        ? 'Animating… $pct%'
                        : 'Done ✓')
                    : 'Press play to fade in',
                style: const TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 12,
                  letterSpacing: 0.5,
                ),
              );
            },
          ),

          const SizedBox(height: 20),

          // ── Controls ──
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _CtaButton(
                label: '▶  Play',
                onPressed: _play,
                primary: true,
              ),
              const SizedBox(width: 12),
              _CtaButton(
                label: '↺  Replay',
                onPressed: _hasStarted ? _replay : null,
              ),
            ],
          ),

          const SizedBox(height: 20),
          _CodeNote(
            code:
                'AnimationController(vsync: this, duration: 1200ms)\n'
                'FadeTransition(opacity: _fadeAnim, child: logo)\n'
                'ScaleTransition(scale: _scaleAnim, child: logo)',
          ),
        ],
      ),
    );
  }
}

// ── Sub-widgets ─────────────────────────────────────────────────────────────

class _LogoMark extends StatelessWidget {
  final bool muted;
  const _LogoMark({this.muted = false});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: muted ? 0.15 : 1.0,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: muted
                  ? null
                  : [
                      BoxShadow(
                        color: const Color(0xFF4F46E5).withOpacity(0.4),
                        blurRadius: 24,
                        spreadRadius: 2,
                      ),
                    ],
            ),
            child: const Center(
              child: Text(
                'F',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'FLUTTER',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w800,
              letterSpacing: 4,
            ),
          ),
          const Text(
            'ANIMATIONS',
            style: TextStyle(
              color: Color(0xFF4F46E5),
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 3,
            ),
          ),
        ],
      ),
    );
  }
}

class _CtaButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool primary;

  const _CtaButton({
    required this.label,
    this.onPressed,
    this.primary = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor:
            primary ? const Color(0xFF4F46E5) : const Color(0xFF1E1E30),
        foregroundColor: Colors.white,
        disabledBackgroundColor: const Color(0xFF1E1E30).withOpacity(0.4),
        disabledForegroundColor: Colors.white24,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 0,
      ),
      child: Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
    );
  }
}

class _CodeNote extends StatelessWidget {
  final String code;
  const _CodeNote({required this.code});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0A14),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF1E1E30)),
      ),
      child: Text(
        code,
        style: const TextStyle(
          color: Color(0xFF6EE7B7),
          fontSize: 11,
          height: 1.7,
          fontFamily: 'monospace',
        ),
      ),
    );
  }
}
