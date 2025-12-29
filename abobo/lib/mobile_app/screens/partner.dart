import 'package:flutter/material.dart';

class Partner extends StatelessWidget {
  const Partner({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  SizedBox(
                    height: 220,
                    child: PageView(
                      children: [
                        Image.asset('assets/salon_1.jpg', fit: BoxFit.cover),
                        // Ajoutez d'autres images selon besoin
                      ],
                    ),
                  ),
                  Positioned(
                    top: 16,
                    left: 16,
                    child: CircleAvatar(
                      backgroundColor: Colors.white70,
                      child: Icon(Icons.arrow_back),
                    ),
                  ),
                  Positioned(
                    top: 16,
                    right: 16,
                    child: Icon(Icons.favorite, color: Colors.redAccent),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Text(
                      'Radiance & Elegance Studio',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    Spacer(),
                    Icon(Icons.star, color: Colors.orange, size: 20),
                    Text('4.8 (365 reviews)',
                        style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Text(
                      '4321 Parkside Blvd Miami, FL 33101',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Icon(Icons.timer, size: 16),
                    SizedBox(width: 4),
                    Text('12 Min • 1.5km'),
                    SizedBox(width: 16),
                    Icon(Icons.attach_money, size: 16),
                    SizedBox(width: 4),
                    Text('\$10 - \$220'),
                  ],
                ),
              ),
              SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Icon(Icons.web),
                    Icon(Icons.directions),
                    Icon(Icons.message),
                    Icon(Icons.group),
                  ],
                ),
              ),
              SizedBox(height: 12),
              TabBarWidget(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  'Lorem ipsum dolor sit amet, consectetur ...',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text('Book Appointment'),
                  style: ElevatedButton.styleFrom(
                    shape: StadiumBorder(),
                    padding: EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.teal,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TabBarWidget extends StatelessWidget {
  final tabs = [
    'About',
    'Services',
    'Specialist',
    'Package',
    'Gallery',
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabs.length,
      child: Column(
        children: [
          TabBar(
            tabs: tabs.map((t) => Tab(child: Text(t))).toList(),
            isScrollable: true,
            indicatorColor: Colors.teal,
            labelColor: Colors.teal,
            unselectedLabelColor: Colors.grey,
          ),
        ],
      ),
    );
  }
}
