import 'package:flutter/material.dart';
import 'explicit_animation_widget.dart';
import 'implicit_animation_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F0F1A),
        title: const Text(
          'CW#5 — Flutter Animations',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: const Color(0xFF4F46E5), height: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Section label ──
            _sectionLabel('01', 'EXPLICIT ANIMATION', 'AnimationController + FadeTransition'),
            const SizedBox(height: 16),
            const ExplicitAnimationWidget(),
            const SizedBox(height: 40),

            // ── Divider ──
            Container(height: 1, color: const Color(0xFF1E1E30)),
            const SizedBox(height: 40),

            // ── Section label ──
            _sectionLabel('02', 'IMPLICIT ANIMATION', 'AnimatedContainer'),
            const SizedBox(height: 16),
            const ImplicitAnimationWidget(),

            const SizedBox(height: 48),

            // ── Footer ──
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF1E1E30)),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Group Submission',
                    style: TextStyle(
                      color: Color(0xFF4F46E5),
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Group Number: 6',
                    style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 13),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Members: [Ahmed Anis] · [Aman] · [TAHA] . [Ghulam Mustafa] .[HASNAIN BABAR]',
                    style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 13),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Course: Mobile Application Development — CW#5',
                    style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(String number, String title, String subtitle) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          number,
          style: const TextStyle(
            color: Color(0xFF4F46E5),
            fontSize: 28,
            fontWeight: FontWeight.w900,
            height: 1,
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w800,
                letterSpacing: 2,
              ),
            ),
            Text(
              subtitle,
              style: const TextStyle(
                color: Color(0xFF6B7280),
                fontSize: 11,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
