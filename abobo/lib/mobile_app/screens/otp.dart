import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

import 'package:abobo/mobile_app/app_theme.dart';
import 'package:abobo/mobile_app/widgets/custom_keypad.dart';
import 'package:abobo/mobile_app/screens/auth/interests.dart';

import 'package:abobo/mobile_app/widgets/verifying_dots.dart';

class OTP extends StatefulWidget {
  const OTP({super.key});

  @override
  _OTPState createState() => _OTPState();
}

class _OTPState extends State<OTP> {
  final TextEditingController _pinController = TextEditingController();
  bool _isVerifying = false;
  bool _isFilled = false;

  void _onKeyPressed(String value) {
    if (value == 'backspace') {
      if (_pinController.text.isNotEmpty) {
        _pinController.text = _pinController.text.substring(0, _pinController.text.length - 1);
      }
    } else if (_pinController.text.length < 4) {
      _pinController.text += value;
    }
    setState(() {
      _isFilled = _pinController.text.length == 4;
    });
  }

  void _verifyCode() {
    if (!_isFilled) return;
    setState(() => _isVerifying = true);
    // Simuler un appel réseau
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const Interests()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 60,
      height: 60,
      textStyle: const TextStyle(fontSize: 22, color: AppTheme.primaryColor),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Vérification du code"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  const Text("Nous avons envoyé un code OTP via SMS", textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: Colors.grey)),
                  const SizedBox(height: 10),
                  const Text("+1 123456789", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 40),
                  Pinput(
                    length: 4,
                    controller: _pinController,
                    readOnly: true, // Pour utiliser notre clavier personnalisé
                    defaultPinTheme: defaultPinTheme,
                    focusedPinTheme: defaultPinTheme.copyWith(
                      decoration: defaultPinTheme.decoration!.copyWith(
                        border: Border.all(color: Colors.orange),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  if (_isVerifying)
                    VerifyingDots(isVerifying: _isVerifying),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: _isFilled && !_isVerifying ? _verifyCode : null,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      backgroundColor: _isVerifying ? Colors.grey.shade400 : (_isFilled ? AppTheme.accentColor : AppTheme.accentColor.withOpacity(0.5)),
                    ),
                    child: const Text('Vérifier'),
                  ),
                ],
              ),
            ),
          ),
          CustomKeypad(onKeyPressed: _onKeyPressed),
        ],
      ),
    );
  }
  Widget buildLoadingDot(int index) {
    return Container(
      height: 10,
      width: 10,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        color: index == 0 ? AppTheme.accentColor : Colors.grey.shade300,
        shape: BoxShape.circle,
      ),
    );
  }
}