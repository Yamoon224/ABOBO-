import 'package:abobo/mobile_app/widgets/helpers.dart';
import 'package:flutter/material.dart';
import 'package:abobo/mobile_app/app_theme.dart';

class Home extends StatelessWidget {
  Home({super.key});

  final List<Map<String, dynamic>> partners = [
    {
      "title": "Pent House Apartment",
      "location": "7277 Rue Saint-Jacques, Montréal",
      "price": 750,
      "rating": 4.0,
      "image": "https://picsum.photos/400/300?1",
    },
    {
      "title": "Luxury Villa",
      "location": "190 Robinson St, Moncton",
      "price": 920,
      "rating": 4.0,
      "image": "https://picsum.photos/400/300?2",
    }
  ];

  final List<Map<String, dynamic>> destinations = [
    {
      "image": 'assets/images/destinations/1.png',
      "title": 'Les chambres du Prélat',
      "address": "Rue T170, N'Dotra, Abobo",
      "icon": Icons.hotel,
    },
    {
      "image": 'assets/images/destinations/2.png',
      "title": 'Silver MOON Hotel',
      "address": 'Abobo Akéïkoi',
      "icon": Icons.hotel,
    },
    {
      "image": 'assets/images/destinations/3.png',
      "title": 'GTS',
      "address": 'Abobo Anonkoua 3',
      "icon": Icons.business,
    },
    {
      "image": 'assets/images/destinations/4.png',
      "title": 'AGORA ABOBO',
      "address": 'Abobo Akéïkoi',
      "icon": Icons.stadium,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset('assets/images/logo/pink.png'), // Icône du logo
        ),
        title: const Text('John Kevin', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWeatherCard(context),
            _buildCategoryList(),
            _buildTitle("Actions rapides"),
            _buildQuickActions(),
            _buildTitle("A l'heure là"),
            _buildAdBanner(),
            _buildTitle("Bon plans", showMore: true),
            _buildGoodDeals(),
            _buildTitle("Destinations", showMore: true),
            _buildDestinations(destinations),

            const SizedBox(height: 20),
            _buildTitle("Partenaires", showMore: true),
            _buildVerticalList(context, partners),
          ],
        ),
      ),
    );
  }

  // Chacune de ces méthodes peut être extraite dans son propre widget
  Widget _buildWeatherCard(BuildContext context) => Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: const DecorationImage(
            image: AssetImage('assets/images/weather_bg.png'), // Votre image de fond
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Text('26°', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                    SizedBox(width: 10),
                    const Text('Vendredi 08 Aout', style: TextStyle(color: Colors.white)),
                  ],
                ),
                Icon(Icons.wb_sunny, size: 40, color: Colors.orange), // Icône météo
              ],
            ),

            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.location_on, color: Colors.white, size: 18),
              label: const Text('Ta position actuelle', style: TextStyle(color: Colors.white, fontSize: 16)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black.withOpacity(0.3),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                shape: const StadiumBorder(),
              ),
            ),
          ],
        ),
      ),
    );

  // lib/screens/home/home_screen.dart (ajoutez ou remplacez cette méthode dans votre classe HomeScreen)

  // 4. Liste des catégories
  Widget _buildCategoryList() {
    // Données pour nos catégories
    final List<Map<String, dynamic>> categories = [
      {'icon': Icons.business_center, 'label': 'Entreprises', 'color': Colors.green.shade100},
      {'icon': Icons.account_balance, 'label': 'Banque', 'color': Colors.yellow.shade200},
      {'icon': Icons.menu_book, 'label': 'Bibliothèque', 'color': Colors.yellow.shade200},
      {'icon': Icons.restaurant, 'label': 'Boucherie', 'color': Colors.red.shade100},
      {'icon': Icons.bakery_dining, 'label': 'Boulangerie', 'color': Colors.red.shade100},
      {'icon': Icons.local_gas_station, 'label': 'Garages', 'color': Colors.blue.shade100},
    ];

    return SizedBox(
      height: 110, // Hauteur suffisante pour l'icône, le texte et l'espacement
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16.0), // Espace sur les côtés
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return _buildCategoryItem(
            category['icon'],
            category['label'],
            category['color'],
          );
        },
      ),
    );
  }

  // Widget de support pour créer une seule icône de catégorie
  Widget _buildCategoryItem(IconData icon, String label, Color color) => Padding(
      padding: const EdgeInsets.only(right: 16.0), // Espace entre les icônes
      child: InkWell(
        onTap: () {
          // Logique à exécuter lors du clic sur une catégorie
          print("$label cliqué !");
        },
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          width: 70, // Largeur fixe pour chaque item
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Le cercle avec l'icône
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: AppTheme.primaryColor.withOpacity(0.8), // Utilise la couleur primaire du thème
                  size: 28,
                ),
              ),
              const SizedBox(height: 8),
              // Le libellé de la catégorie
              Text(
                label,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );

  Widget _buildQuickActions() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _quickActionCard('Web TV', Icons.tv, Colors.orange.shade200),
        _quickActionCard('Meilleures destinations', Icons.location_pin, Colors.green.shade200),
        _quickActionCard('Football Abobolais', Icons.sports_soccer, AppTheme.primaryColor),
      ],
    ),
  );

  Widget _quickActionCard(String title, IconData icon, Color color) {
    return Expanded(
      child: Column(
        children: [
          Card(
            color: color,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Icon(icon, color: color.computeLuminance() > 0.5 ? Colors.black : Colors.white),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: EdgeInsets.only(bottom: title.length < 18 ? 16.0 : 0.0),
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
          )
        ],
      ),
    );
  }

  Padding _buildTitle(String title, {bool showMore = false}) => Padding(
    padding: const EdgeInsets.all(16.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        if (showMore)
          ElevatedButton.icon(
            onPressed: () {},
            label: const Text(
              'Voir Plus',
              style: TextStyle(color: AppTheme.primaryColor, fontSize: 12),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6), // ← réduit le padding
              minimumSize: Size(0, 0), // ← enlève la taille minimale par défaut
              tapTargetSize: MaterialTapTargetSize.shrinkWrap, // ← évite un bouton trop haut
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
                side: const BorderSide(
                  color: AppTheme.primaryColor,
                  width: 1,
                ),
              ),
            ),
          )
      ],
    ),
  );

  // 1. Bannière Publicitaire ("A l'heure là")
  Widget _buildAdBanner() => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            // L'image de fond
            Image.asset(
              'assets/images/ad_banner.png', // Remplacez par votre image
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            // Un dégradé pour améliorer la lisibilité du texte
            Container(
              height: 150,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
            ),
            // Le contenu texte
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    color: Colors.orange,
                    child: const Text(
                      "Tout-en-un",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Tous connectés\navec la Super App",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

  // 2. Cartes "Bon plans"
  Widget _buildGoodDeals() => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          Expanded(
            child: dealCard(imagePath: 'assets/images/deals/1.png'),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: dealCard(imagePath: 'assets/images/deals/2.png'),
          ),
        ],
      ),
    );

  // Widget de support pour une seule carte "Bon plan"


  // 3. Cartes "Destinations"
  Widget _buildDestinations(destinations) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16.0),
    child: SizedBox(
      height: 200, // 👈 important !
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: destinations.length,
        itemBuilder: (context, index) {
          final item = destinations[index];
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: destinationCard(
              imagePath: item["image"]!,
              title: item["title"]!,
              address: item["address"]!,
              icon: item["icon"] as IconData,
            ),
          );
        },
      ),
    ),
  );

  // Widget de support pour une seule carte "Destination"



  Widget _buildTabButton(String text, bool isActive) => ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: isActive ? Colors.blue : Colors.grey[200],
      foregroundColor: isActive ? Colors.white : Colors.black,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
    onPressed: () {},
    child: Text(text),
  );

  Widget _buildHorizontalList(BuildContext context, partners) => SizedBox(
    height: 220,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: partners.length,
      itemBuilder: (context, index) {
        final item = partners[index];
        return GestureDetector(
          onTap: () => Navigator.pushNamed(context, '/details'),
          child: Container(
            width: 200,
            margin: EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: DecorationImage(
                image: NetworkImage(item['image']),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              padding: EdgeInsets.all(10),
              alignment: Alignment.bottomLeft,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
              child: Text(
                "${item['title']}\n\$${item['price']}",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        );
      },
    ),
  );

  Widget _buildVerticalList(BuildContext context, List<dynamic> partners) => Column(
    children: partners.map<Widget>((item) => ListTile(
        onTap: () => Navigator.pushNamed(context, '/details'),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(item['image'], width: 60, height: 60, fit: BoxFit.cover),
        ),
        title: Text(item['title']),
        subtitle: Text(item['location']),
        trailing: Text("\$${item['price']}"),
      )).toList(),
  );
}