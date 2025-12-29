import 'dart:async';
import 'package:abobo/mobile_app/app_theme.dart';
import 'package:flutter/material.dart';

class VerifyingDots extends StatefulWidget {
  final bool isVerifying;

  const VerifyingDots({super.key, required this.isVerifying});

  @override
  State<VerifyingDots> createState() => _VerifyingDotsState();
}

class _VerifyingDotsState extends State<VerifyingDots> {
  int _activeDot = 0;
  Timer? _timer;

  @override
  void didUpdateWidget(covariant VerifyingDots oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isVerifying && _timer == null) {
      // Démarre l’animation quand on commence à vérifier
      _timer = Timer.periodic(const Duration(milliseconds: 400), (timer) {
        setState(() {
          _activeDot = (_activeDot + 1) % 4; // cycle entre 0-3
        });
      });
    } else if (!widget.isVerifying && _timer != null) {
      // Stoppe l’animation si la vérification s’arrête
      _timer?.cancel();
      _timer = null;
      _activeDot = 0;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Widget _buildDot(int index) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 300),
      opacity: _activeDot == index ? 1.0 : 0.3,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          color: AppTheme.primaryColor, // tu peux mettre AppTheme.primaryColor
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isVerifying) return const SizedBox.shrink();

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(4, (i) => _buildDot(i)),
        ),
        const SizedBox(height: 10),
        const Text(
          "Vérification en cours",
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}
