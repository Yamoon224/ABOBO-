import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:abobo/mobile_app/app_theme.dart';
import 'package:abobo/mobile_app/screens/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingItem {
  final String illustration;
  final String text;

  OnboardingItem({required this.illustration, required this.text});
}

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  _OnboardingState createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingItem> _items = [
    OnboardingItem(
      illustration: 'assets/images/illustrations/statement-pana.svg',
      text: "Choisissez l'endroit à visiter et appréciez l'écosystème",
    ),
    OnboardingItem(
      illustration: 'assets/images/illustrations/notifications-rafiki.svg',
      text: "Recevez des notifications d'événements d'un lieu touristique",
    ),
    OnboardingItem(
      illustration: 'assets/images/illustrations/way-pana.svg',
      text: "Partez à l'aventure",
    ),
  ];

  Future<void> _navigateToMain() async {
    await Future.delayed(const Duration(seconds: 3)); // durée du splash

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isFirstLaunch', false);

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Main()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _items.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(_items[index].illustration, height: 250),
                        const SizedBox(height: 60),
                        Text(
                          _items[index].text,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _items.length,
                      (index) => buildDot(index),
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  if (_currentPage < _items.length - 1) {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeIn,
                    );
                  } else {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const Main()),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                child: Text(_currentPage < _items.length - 1 ? 'Suivant' : 'Commencer'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDot(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: 10,
      width: 10,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        color: _currentPage == index ? Colors.orange : AppTheme.darkGrey,
        shape: BoxShape.circle,
      ),
    );
  }
}