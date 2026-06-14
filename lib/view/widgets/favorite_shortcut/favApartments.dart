import 'package:flutter/material.dart';
import 'package:flutter_application_project/data/model/model_show_favorites.dart';

// ignore: must_be_immutable
class Favapartments extends StatelessWidget {
  
  // تغيير النوع من Map إلى المودل الخاص بكِ
  final List<model_show_favorites> items;

  Favapartments({super.key, required this.items});
List itemss = [
    {
      "imageName": "assets/images/photo_2026-01-15_12-31-24.jpg",
    },
    {
      "imageName": "assets/images/photo_2026-01-15_12-31-25.jpg",
    },
    {
      "imageName": "assets/images/photo_2026-01-15_12-32-00.jpg",
    },
    {
      "imageName": "assets/images/photo_2026-01-15_13-11-36.jpg",
    },
    {
      "imageName": "assets/images/photo_2026-01-15_13-11-37.jpg",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisExtent: 300,
          childAspectRatio: 0.75,
          crossAxisSpacing: 10,
        ),
        itemBuilder: (context, i) {
          final item = items[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 15),
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(20),
              child: Column(
                children: [
                  Expanded(
                    flex: 9,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                    child: Image.asset(
                        itemss[i % itemss.length]["imageName"],
                        fit: BoxFit.cover,
                        width: double.infinity,
                        errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.broken_image),
                          ),

                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      color: Colors.grey[200],
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("${item.city} - ${item.area}",
                              style: const TextStyle(fontSize: 12, color: Colors.grey)),
                          const Spacer(),
                          Text("${item.pricePerDay} \$",
                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}