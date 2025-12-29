import 'package:flutter/material.dart';
import 'package:abobo/mobile_app/app_theme.dart';
import 'package:abobo/mobile_app/screens/otp.dart'; // Pour la démo, on navigue directement

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/soccer_players.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.4,
              padding: const EdgeInsets.all(24.0),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Image.asset('assets/images/logo/pink.png', height: 40), // Logo coloré
                  const Text(
                    "Découvre les chics endroits d'Abobo dans une seule appli et bien plus",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(height: 15),
                  OutlinedButton(
                    onPressed: () {
                      _showInscriptionModal(context);
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.primaryColor,
                      side: const BorderSide(color: AppTheme.primaryColor),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text('Inscription', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      // Logique de connexion
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text('Connexion'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showInscriptionModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
          height: MediaQuery.of(context).size.height * 0.75,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(icon: Icon(Icons.close), onPressed: () => Navigator.pop(context)),
              ),
              Center(child: Image.asset('assets/images/logo/pink.png', height: 40)),
              const SizedBox(height: 16),
              const Center(
                child: Text('Inscription', style: TextStyle(color: AppTheme.primaryColor, fontSize: 24, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 16),
              const Center(
                child: Text('Ajout de N° de téléphone', style: TextStyle(color: Colors.grey, fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 24),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Choisissez un pays',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: 'N° de téléphone',
                  border: const UnderlineInputBorder(), // bordure uniquement en bas
                  enabledBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey), // couleur quand pas focus
                  ),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: AppTheme.primaryColor, width: 3), // couleur quand focus
                  ),
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // Ferme le modal
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OTP()));
                },
                style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                child: const Text('Suivant'),
              ),
              const SizedBox(height: 20),
              Center(
                child: RichText(
                    text: const TextSpan(
                        style: TextStyle(color: Colors.black, fontSize: 14),
                        children: [
                          TextSpan(text: "Possèdes-tu un compte ici. "),
                          TextSpan(
                              text: "Connexion",
                              style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)
                          ),
                        ]
                    )
                ),
              )
            ],
          )
      ),
    );
  }
}