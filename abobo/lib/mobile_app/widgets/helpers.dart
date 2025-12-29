import 'package:flutter/material.dart';
import 'package:abobo/mobile_app/app_theme.dart';


Row partners(partners) => Row(
  children: partners
    .map(
      (s) => Expanded(
        child: Column(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage(s['img']!),
              radius: 32,
            ),
            SizedBox(height: 8),
            Text(s['name']!,
                style: TextStyle(fontWeight: FontWeight.bold)),
            Text(s['role']!,
                style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    ).toList()
);

SizedBox destinationCard({
  required String imagePath,
  required String title,
  required String address,
  required IconData icon,
}) => SizedBox(
  width: 180, // 👈 largeur fixe pour chaque carte
  child: Card(
    clipBehavior: Clip.antiAlias,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    elevation: 3,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image
        Image.asset(
          imagePath,
          height: 100,
          width: double.infinity,
          fit: BoxFit.cover,
        ),

        // Contenu texte + icône
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
                child: Icon(
                  icon,
                  size: 18,
                  color: AppTheme.primaryColor,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      address,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  ),
);

Card dealCard({required String imagePath}) => Card(
  clipBehavior: Clip.antiAlias,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
  child: Image.asset(
    imagePath,
    height: 150,
    width: double.infinity,
    fit: BoxFit.cover,
  ),
);