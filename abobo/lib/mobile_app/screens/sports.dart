import 'package:flutter/material.dart';
import 'package:abobo/mobile_app/app_theme.dart';

class Sports extends StatelessWidget {
  const Sports({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(padding: const EdgeInsets.all(8.0), child: Image.asset('assets/images/logo/pink.png')),
        title: const Text('Sports', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderImage(),
            _buildSectionTitle("Actualités", "Mardi 05 Août"),
            _buildMatchResultCard(),
            _buildNewsCard(
              context,
              title: "Coupe Nationale (1/2 finale) : l'ASEC Mimosas bat OSA et file en finale",
              date: "02 JUIL",
            ),
            _buildSectionTitle(" ", "Mardi 05 Août"),
            _buildNewsCard(
              context,
              imagePath: 'assets/images/soccer_action.png',
              title: "Ligue 1 LONACI (18è J) : l'ASEC humilie OSA, le FC San Pedro renverse LYS, la SOA terrasse Bouaké, Mouna...",
              date: "15 FÉV",
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextButton(onPressed: () {}, child: const Text('Voir plus', style: TextStyle(color: AppTheme.primaryColor))),
            ),
            _buildSectionTitle("Dans les coulisse", ""),
            _buildNewsCard(
              context,
              imagePath: 'assets/images/team_presentation.png',
              title: "Lancement officiel du site internet du FC OSA | Sport-ivoire.ci",
              isSmall: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderImage() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Image.asset('assets/images/football_header.png', fit: BoxFit.cover, height: 180, width: double.infinity),
        const Text('Football\nAbobolais',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold, letterSpacing: 2)),
      ],
    );
  }

  Widget _buildSectionTitle(String title, String date) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
      child: Row(
        children: [
          Text(title, style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
          const Spacer(),
          Text(date, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildMatchResultCard() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      color: const Color(0xFFC0003E),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _teamInfo('Osa FC', 'assets/images/osa_fc_logo.png'),
                const Text('3 - 1', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                _teamInfo('ASEC Mimosas', 'assets/images/asec_logo.png'),
              ],
            ),
            const Divider(color: Colors.white54, height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Pokou Serge - Diarrassouba\nDagrou Andrew", style: TextStyle(color: Colors.white, fontSize: 12)),
                Text("Lasme Gnagne", style: TextStyle(color: Colors.white, fontSize: 12)),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _teamInfo(String name, String logoPath) {
    return Column(
      children: [
        Image.asset(logoPath, height: 40),
        const SizedBox(height: 8),
        Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildNewsCard(BuildContext context, {String? imagePath, required String title, String? date, bool isSmall = false}) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (imagePath != null)
            Image.asset(imagePath, fit: BoxFit.cover, height: isSmall ? 150 : 200, width: double.infinity),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                if (date != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      color: Colors.blueAccent,
                      child: Text(date, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
              ],
            ),
          )
        ],
      ),
    );
  }
}