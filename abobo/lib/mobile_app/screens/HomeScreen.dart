import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final specialists = [
    {'name': 'Sophia T.', 'role': 'Nail Artist', 'img': 'assets/sophia.jpg'},
    {'name': 'Mason P.', 'role': 'Hair Artist', 'img': 'assets/mason.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffE8F3F1),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              // Location & search
              Row(
                children: [
                  Icon(Icons.location_on, color: Colors.teal),
                  SizedBox(width: 4),
                  Text('New York, USA'),
                  Spacer(),
                  Icon(Icons.notifications_none),
                ],
              ),
              SizedBox(height: 14),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 20),
              // Offers
              OfferCarouselWidget(),
              SizedBox(height: 20),
              // Services
              Row(
                children: [
                  ServiceChip(icon: Icons.cut, label: 'Haircuts'),
                  SizedBox(width: 8),
                  ServiceChip(icon: Icons.spa, label: 'Nail Care'),
                  SizedBox(width: 8),
                  ServiceChip(icon: Icons.brush, label: 'Make Up'),
                ],
              ),
              SizedBox(height: 20),
              Text('Top Specialist',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  )),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.wallet), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
        ],
      ),
    );
  }
}

class ServiceChip extends StatelessWidget {
  final IconData icon;
  final String label;

  ServiceChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 18, color: Colors.teal),
      label: Text(label),
      backgroundColor: Colors.white,
    );
  }
}

class OfferCarouselWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      child: PageView(
        children: [
          Card(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16)),
            child: Row(
              children: [
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Limited Deals Today',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14)),
                      SizedBox(height: 5),
                      Text('Get Special Offer\nUp to 20%',
                          style: TextStyle(fontSize: 12)),
                      ElevatedButton(
                        onPressed: () {},
                        child: Text('Claim'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          minimumSize: Size(60, 28),
                        ),
                      ),
                    ],
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    'assets/haircut_offer.jpg',
                    height: 80,
                    width: 80,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 10),
              ],
            ),
          ),
          // Ajouter d'autres offres si nécessaire
        ],
      ),
    );
  }
}
