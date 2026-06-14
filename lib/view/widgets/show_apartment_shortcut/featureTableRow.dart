import 'package:flutter/material.dart';

class FeatureTableRow extends StatelessWidget {
  final String feature;
  final bool isAvailable;

  const FeatureTableRow({
    super.key,
    required this.feature,
    required this.isAvailable,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(feature, style: const TextStyle(fontSize: 16)),
          Row(
            children: [
              // خانة "نعم"
              Container(
                width: 40,
                height: 30,
                decoration: BoxDecoration(
                  color: isAvailable
                      ? Colors.green.withOpacity(0.1)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: isAvailable
                    ? const Icon(Icons.check, color: Colors.green, size: 20)
                    : null,
              ),
              const SizedBox(width: 20),
              // خانة "لا"
              Container(
                width: 40,
                height: 30,
                decoration: BoxDecoration(
                  color: !isAvailable
                      ? Colors.red.withOpacity(0.1)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: !isAvailable
                    ? const Icon(Icons.close, color: Colors.red, size: 20)
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
