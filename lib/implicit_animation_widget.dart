import 'package:flutter/material.dart';

/// IMPLICIT ANIMATION
/// Uses [AnimatedContainer] — Flutter automatically interpolates between
/// the old and new property values whenever they change via setState.
/// No AnimationController is needed; the widget handles everything internally.
class ImplicitAnimationWidget extends StatefulWidget {
  const ImplicitAnimationWidget({super.key});

  @override
  State<ImplicitAnimationWidget> createState() =>
      _ImplicitAnimationWidgetState();
}

class _ImplicitAnimationWidgetState extends State<ImplicitAnimationWidget> {
  // ── State that drives the AnimatedContainer ────────────────────────────
  bool _expanded = false;
  int _colorIndex = 0;

  static const List<List<Color>> _gradients = [
    [Color(0xFF4F46E5), Color(0xFF7C3AED)], // indigo → violet
    [Color(0xFF0EA5E9), Color(0xFF06B6D4)], // sky → cyan
    [Color(0xFF10B981), Color(0xFF059669)], // emerald → green
    [Color(0xFFF59E0B), Color(0xFFEF4444)], // amber → red
  ];

  void _toggle() {
    setState(() {
      _expanded = !_expanded;
      if (_expanded) _colorIndex = (_colorIndex + 1) % _gradients.length;
    });
  }

  List<Color> get _currentGradient => _gradients[_colorIndex];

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
          // ── AnimatedContainer ──
          Center(
            child: GestureDetector(
              onTap: _toggle,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOutCubic,

                // Dimensions morph between two states
                width: _expanded ? 220 : 100,
                height: _expanded ? 220 : 100,

                // Border radius collapses from circle to rounded rect
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: _currentGradient,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(_expanded ? 28 : 60),
                  boxShadow: [
                    BoxShadow(
                      color: _currentGradient[0].withOpacity(0.35),
                      blurRadius: _expanded ? 40 : 10,
                      spreadRadius: _expanded ? 4 : 0,
                    ),
                  ],
                ),

                // Content animates alongside the container
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: _expanded
                      ? _ExpandedContent(key: const ValueKey('expanded'))
                      : _CollapsedContent(key: const ValueKey('collapsed')),
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          Text(
            _expanded ? 'Tap to collapse' : 'Tap to expand',
            style: const TextStyle(color: Color(0xFF6B7280), fontSize: 12),
          ),

          const SizedBox(height: 20),

          // ── Property table ──
          _PropertyTable(expanded: _expanded),

          const SizedBox(height: 20),

          _CodeNote(
            code:
                'AnimatedContainer(\n'
                '  duration: Duration(milliseconds: 600),\n'
                '  curve: Curves.easeInOutCubic,\n'
                '  width: _expanded ? 220 : 100,\n'
                '  height: _expanded ? 220 : 100,\n'
                '  decoration: BoxDecoration(gradient: …),\n'
                ')',
          ),
        ],
      ),
    );
  }
}

// ── Sub-widgets ─────────────────────────────────────────────────────────────

class _ExpandedContent extends StatelessWidget {
  const _ExpandedContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.flutter_dash, color: Colors.white, size: 48),
        SizedBox(height: 8),
        Text(
          'Implicit',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 16,
            letterSpacing: 1,
          ),
        ),
        Text(
          'Animation',
          style: TextStyle(
            color: Colors.white70,
            fontSize: 12,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }
}

class _CollapsedContent extends StatelessWidget {
  const _CollapsedContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const Icon(Icons.add, color: Colors.white, size: 32);
  }
}

class _PropertyTable extends StatelessWidget {
  final bool expanded;
  const _PropertyTable({required this.expanded});

  @override
  Widget build(BuildContext context) {
    final rows = [
      ['width', expanded ? '220 px' : '100 px'],
      ['height', expanded ? '220 px' : '100 px'],
      ['borderRadius', expanded ? '28' : '60 (circle)'],
      ['boxShadow blur', expanded ? '40' : '10'],
    ];

    return Table(
      border: TableBorder.all(color: const Color(0xFF1E1E30), width: 1),
      columnWidths: const {
        0: FlexColumnWidth(1),
        1: FlexColumnWidth(1),
      },
      children: [
        _headerRow(),
        ...rows.map(_dataRow),
      ],
    );
  }

  TableRow _headerRow() {
    return TableRow(
      decoration: const BoxDecoration(color: Color(0xFF0A0A14)),
      children: ['Property', 'Current Value'].map((h) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          child: Text(
            h,
            style: const TextStyle(
              color: Color(0xFF4F46E5),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),
        );
      }).toList(),
    );
  }

  TableRow _dataRow(List<String> row) {
    return TableRow(
      children: row.map((cell) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Text(
            cell,
            style: const TextStyle(
              color: Color(0xFF9CA3AF),
              fontSize: 11,
              fontFamily: 'monospace',
            ),
          ),
        );
      }).toList(),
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
