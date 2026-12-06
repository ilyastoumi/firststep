import 'package:flutter/material.dart';

import '../../../core/app_state.dart';
import '../../../core/app_theme.dart';
import 'app_badge.dart';

class OfferCard extends StatelessWidget {
  final Offer offer;
  final VoidCallback onTap;
  final AppStatus? status;
  const OfferCard({
    super.key,
    required this.offer,
    required this.onTap,
    this.status,
  });

  @override
  Widget build(BuildContext context) {
    final ok = offer.postulable;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      offer.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(offer.company),
                    Text(
                      '${offer.domain} • ${offer.city}',
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    Text(
                      '${t('Limite', 'الحد الأقصى')} : ${fmt(offer.deadline)}',
                      style: const TextStyle(
                        color: Color(0xFFC62828),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  AppBadge(
                    status?.label ??
                        (ok ? t('Ouverte', 'مفتوحة') : t('Fermée', 'مغلقة')),
                    status?.color ??
                        (ok
                            ? const Color(0xFF2E7D32)
                            : const Color(0xFF6B7280)),
                  ),
                  ValueListenableBuilder<Set<int>>(
                    valueListenable: favorites,
                    builder: (_, f, _) => IconButton(
                      icon: Icon(
                        f.contains(offer.id) ? Icons.star : Icons.star_border,
                        color: AppTheme.accent,
                      ),
                      onPressed: () => toggleFav(offer.id),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
