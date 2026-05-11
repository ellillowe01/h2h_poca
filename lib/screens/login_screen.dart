// lib/screens/login_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import '../widgets/common_widgets.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),

              // ── Logo / Title ─────────────────────────
              Container(
                width: 90, height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: kNeonGradient,
                  boxShadow: [BoxShadow(color: kNeonBlue.withOpacity(0.5), blurRadius: 30, spreadRadius: 2)],
                ),
                child: const Icon(Icons.favorite_rounded, size: 44, color: Colors.white),
              ),
              const SizedBox(height: 24),
              ShaderMask(
                shaderCallback: (b) => kNeonGradient.createShader(b),
                child: const Text('H2H Poca', style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900, color: Colors.white)),
              ),
              const SizedBox(height: 8),
              Text('Hearts2Hearts Photocard Tracker', style: TextStyle(fontSize: 14, color: kTextMuted)),
              const SizedBox(height: 4),
              Text('Official Color: Sky Blue 💙', style: TextStyle(fontSize: 12, color: kNeonBlue.withOpacity(0.7))),

              const SizedBox(height: 60),

              // ── Dekorasi neon ────────────────────────
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: kBgCard,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: kBorder, width: 0.8),
                  boxShadow: [BoxShadow(color: kNeonBlue.withOpacity(0.08), blurRadius: 20)],
                ),
                child: Column(
                  children: [
                    // Info member row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: ['CM', 'JW', 'YH', 'ST', 'JN', 'AN', 'IN', 'YN'].asMap().entries.map((e) {
                        final colors = memberColors[e.key % memberColors.length];
                        return Container(
                          width: 32, height: 32,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(colors[1]),
                            border: Border.all(color: Color(colors[0]).withOpacity(0.6), width: 1),
                          ),
                          alignment: Alignment.center,
                          child: Text(e.value, style: TextStyle(fontSize: 8, fontWeight: FontWeight.w700, color: Color(colors[0]))),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),
                    Text('Track koleksi photocard kamu', style: TextStyle(fontSize: 13, color: kTextMuted)),
                    Text('semua 8 member H2H!', style: TextStyle(fontSize: 13, color: kSkyBlue, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),

              const Spacer(flex: 2),

              // ── Google Sign In Button ────────────────
              state.isSigningIn
                  ? Container(
                padding: const EdgeInsets.all(16),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: kNeonBlue, strokeWidth: 2)),
                  const SizedBox(width: 12),
                  Text('Signing in...', style: TextStyle(color: kSkyBlue)),
                ]),
              )
                  : GestureDetector(
                onTap: () => state.signInWithGoogle(),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [BoxShadow(color: kNeonBlue.withOpacity(0.2), blurRadius: 15)],
                  ),
                  child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Image.network(
                      'https://www.gstatic.com/firebasejs/ui/2.0.0/images/auth/google.svg',
                      width: 22, height: 22,
                      errorBuilder: (_, __, ___) => const Icon(Icons.g_mobiledata_rounded, size: 24, color: Colors.red),
                    ),
                    const SizedBox(width: 12),
                    const Text('Sign in with Google', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF1A1A1A))),
                  ]),
                ),
              ),

              const SizedBox(height: 16),
              Text('Data disimpan di perangkat ini', style: TextStyle(fontSize: 11, color: kTextMuted)),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}