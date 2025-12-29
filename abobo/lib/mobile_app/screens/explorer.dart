import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class Explorer extends StatefulWidget {
  const Explorer({super.key});

  @override
  State<Explorer> createState() => _ExplorerState();
}

class _ExplorerState extends State<Explorer> {
  static const CameraPosition _abidjan = CameraPosition(
    target: LatLng(5.3600, -4.0083),
    zoom: 12,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const GoogleMap(
            initialCameraPosition: _abidjan,
            myLocationButtonEnabled: true,
          ),
          Positioned(
            top: 50,
            left: 16,
            right: 16,
            child: Column(
              children: [
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Chercher un lieu',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                const SizedBox(height: 10),
                // Ajoutez la liste des catégories ici
              ],
            ),
          ),
          Positioned(
            bottom: 30,
            right: 16,
            child: Column(
              children: [
                FloatingActionButton(onPressed: () {}, backgroundColor: Colors.white, child: const Icon(Icons.layers)),
                const SizedBox(height: 10),
                FloatingActionButton(onPressed: () {}, backgroundColor: Colors.white, child: const Icon(Icons.send)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}