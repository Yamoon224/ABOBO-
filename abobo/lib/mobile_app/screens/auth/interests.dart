import 'package:flutter/material.dart';
import 'package:abobo/mobile_app/app_theme.dart';
import 'package:abobo/mobile_app/screens/onboarding.dart';

class Interests extends StatefulWidget {
  const Interests({super.key});

  @override
  State<Interests> createState() => _InterestsState();
}

class _InterestsState extends State<Interests> {
  final List<String> _interests = [
    'Entreprises', 'Commerces', 'Bars', 'Hôtels', 'Santé bien-être', 'Garages',
    'Bouffe', 'Résidences', 'Night club', 'Jeux', 'Arts', 'Sites touristiques',
    'Bibliothèques', 'Sports', 'Tout Abobo'
  ];
  final Set<String> _selectedInterests = {'Entreprises', 'Santé bien-être', 'Bouffe', 'Arts', 'Sports'};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Centre d'intérêts"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Choisis ce qui t'intéresse",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Wrap(
                spacing: 12.0,
                runSpacing: 12.0,
                alignment: WrapAlignment.center,
                children: _interests.map((interest) {
                  final isSelected = _selectedInterests.contains(interest);
                  return ChoiceChip(
                    label: Text(interest),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedInterests.add(interest);
                        } else {
                          _selectedInterests.remove(interest);
                        }
                      });
                    },
                    backgroundColor: Colors.white,
                    selectedColor: AppTheme.primaryColor,
                    labelStyle: TextStyle(
                        color: isSelected ? Colors.white : AppTheme.primaryColor,
                        fontWeight: FontWeight.w500
                    ),
                    shape: StadiumBorder(
                        side: BorderSide(color: isSelected ? AppTheme.primaryColor : Colors.grey.shade400)
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  );
                }).toList(),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const Onboarding()),
                );
              },
              child: const Text('Suivant'),
            ),
          ],
        ),
      ),
    );
  }
}