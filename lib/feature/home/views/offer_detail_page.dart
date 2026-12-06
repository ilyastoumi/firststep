import 'package:flutter/material.dart';

import '../../../core/app_state.dart';
import '../../../core/app_theme.dart';
import 'apply_form_page.dart';

class OfferDetailPage extends StatelessWidget {
  final Offer offer;
  const OfferDetailPage({super.key, required this.offer});

  Widget _row(String l, String v) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        SizedBox(
          width: 110,
          child: Text(l, style: const TextStyle(color: Colors.grey)),
        ),
        Text(v, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t("Détail de l'offre", 'تفاصيل العرض'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            offer.title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(offer.company, style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 16),
          _row(t('Domaine', 'المجال'), offer.domain),
          _row(t('Localisation', 'المكان'), offer.city),
          _row(t('Date limite', 'آخر أجل'), fmt(offer.deadline)),
          const SizedBox(height: 16),
          Text(
            t('Description', 'الوصف'),
            style: const TextStyle(
              color: AppTheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(offer.description),
          const SizedBox(height: 16),
          Text(
            t('Compétences requises', 'المهارات المطلوبة'),
            style: const TextStyle(
              color: AppTheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          Wrap(
            spacing: 8,
            children: offer.skills.map((s) => Chip(label: Text(s))).toList(),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListenableBuilder(
            listenable: Listenable.merge([applications, favorites]),
            builder: (_, _) {
              final applied = hasApplied(offer);
              final ok = offer.postulable && !applied;
              return Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: ok
                          ? () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ApplyFormPage(offer: offer),
                              ),
                            )
                          : null,
                      child: Text(
                        ok
                            ? t('Postuler', 'تقدّم')
                            : applied
                            ? t('Deja postule', 'تم الترشح')
                            : t('Offre fermee', 'العرض مغلق'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton(
                    onPressed: () => toggleFav(offer.id),
                    child: Icon(
                      favorites.value.contains(offer.id)
                          ? Icons.star
                          : Icons.star_border,
                      color: AppTheme.accent,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
