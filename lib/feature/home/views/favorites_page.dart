import 'package:flutter/material.dart';

import '../../../core/app_state.dart';
import '../../../core/mock_data.dart';
import '../widgets/offer_card.dart';
import 'offer_detail_page.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t('Favoris', 'المفضلة'))),
      body: ListenableBuilder(
        listenable: Listenable.merge([favorites, applications]),
        builder: (_, _) {
          final list = offers
              .where((o) => favorites.value.contains(o.id))
              .toList();
          if (list.isEmpty) {
            return Center(child: Text(t('Aucun favori', 'لا توجد مفضلات')));
          }
          return ListView(
            children: list
                .map(
                  (o) => OfferCard(
                    offer: o,
                    status: statusOf(o),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => OfferDetailPage(offer: o),
                      ),
                    ),
                  ),
                )
                .toList(),
          );
        },
      ),
    );
  }
}
