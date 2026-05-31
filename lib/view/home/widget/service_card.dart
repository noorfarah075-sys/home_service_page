import 'package:flutter/material.dart';
import 'package:home_service_app/core/res/colors_manager.dart';
import 'package:home_service_app/core/res/hieght_manager.dart';
import 'package:home_service_app/model/service_model.dart';


class ServiceCard extends StatelessWidget {
  final ServiceModel service;

  const ServiceCard({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorsManager.cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              service.imageUrl,
              height: HeightManager.h110,
              width: double.infinity,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  height: HeightManager.h110,
                  color: ColorsManager.accent,
                  child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                );
              },
              errorBuilder: (_, __, ___) => Container(
                height: HeightManager.h110,
                color: ColorsManager.accent,
                child: const Icon(Icons.broken_image, color: ColorsManager.grey),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ...List.generate(5, (i) => Icon(
                      i < service.rating.floor() ? Icons.star : Icons.star_border,
                      size: 12,
                      color: ColorsManager.gold,
                    )),
                    const SizedBox(width: 4),
                    Text(
                      '(${service.reviews} Reviews)',
                      style: const TextStyle(color: ColorsManager.grey, fontSize: 9),
                    ),
                  ],
                ),

                const SizedBox(height: 4),

                // ── Title ──
                Text(
                  service.title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  maxLines: 1,
                ),

                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      '\$${service.newPrice.toInt()}',
                      style: const TextStyle(
                        color: ColorsManager.blue,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '\$${service.oldPrice.toInt()}',
                      style: const TextStyle(
                        color: ColorsManager.grey,
                        fontSize: 11,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 10,
                      backgroundColor: ColorsManager.accent,
                      child: Icon(Icons.person, size: 12, color: ColorsManager.white),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            service.providerName,
                            style: const TextStyle(color: ColorsManager.white, fontSize: 10),
                            overflow: TextOverflow.ellipsis,
                          ),
                          const Text(
                            'Service Provider',
                            style: TextStyle(color: ColorsManager.grey, fontSize: 9),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
