import 'package:flutter/material.dart';

class Ticket extends StatelessWidget {
  const Ticket({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tickets de réservation')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderImage(),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('Ticket des matchs', style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
            ),
            _buildTicketCard('OSA FC', 'Valencia CF'),
            _buildTicketCard('Valencia CF', 'OSA FC'),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderImage() => Stack(
    alignment: Alignment.center,
    children: [
      Image.asset('assets/images/soccer_players.png', height: 200, width: double.infinity, fit: BoxFit.cover, color: Colors.black.withOpacity(0.5), colorBlendMode: BlendMode.darken,),
      Column(
        children: const [
          Text('Espace tickets des matchs', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Les billets seront bientôt disponible', style: TextStyle(color: Colors.white70)),
        ],
      )
    ],
  );
  Widget _buildTicketCard(String teamA, String teamB) => Card(
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _teamInfo(teamA, 'assets/logos/osa_fc_logo.png'),
              Column(children: const [Text('LONACI LEAGUE'), Text('SAM 13 SEP', style: TextStyle(fontWeight: FontWeight.bold))]),
              _teamInfo(teamB, 'assets/logos/valencia_cf_logo.png'),
            ],
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: (){}, child: const Text('Acheter un ticket'), style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 44)))
        ],
      ),
    ),
  );

  Widget _teamInfo(String name, String logoPath) => Column(
    children: [
      Image.asset(logoPath, height: 40),
      const SizedBox(height: 8),
      Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
    ],
  );
}