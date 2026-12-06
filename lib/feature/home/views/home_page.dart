import 'package:flutter/material.dart';

import '../../../core/app_state.dart';
import '../../../core/app_theme.dart';
import '../../../core/mock_data.dart';
import '../widgets/offer_card.dart';
import 'offer_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String q = '';
  String? domain, city;

  Widget _dd(
    String hint,
    String? value,
    List<String> items,
    ValueChanged<String?> on,
  ) => Expanded(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: DropdownButton<String?>(
        isExpanded: true,
        hint: Text(hint),
        value: value,
        items: [
          DropdownMenuItem<String?>(
            value: null,
            child: Text(t('Tous', 'الكل')),
          ),
          ...items.map(
            (e) => DropdownMenuItem<String?>(value: e, child: Text(e)),
          ),
        ],
        onChanged: on,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final list = offers.where((o) {
      final text = '${o.title} ${o.company} ${o.description}'.toLowerCase();
      return (domain == null || o.domain == domain) &&
          (city == null || o.city == city) &&
          (q.isEmpty || text.contains(q.toLowerCase()));
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/IMAGE/logo.png', height: 28),
            const SizedBox(width: 8),
            const Text('FirstStep'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => isArabic.value = !isArabic.value,
            child: Text(
              isArabic.value ? 'FR' : 'ع',
              style: const TextStyle(
                color: AppTheme.accent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: t('Rechercher un stage…', 'ابحث عن تربص…'),
              ),
              onChanged: (v) => setState(() => q = v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                _dd(
                  t('Domaine', 'المجال'),
                  domain,
                  offers.map((o) => o.domain).toSet().toList(),
                  (v) => setState(() => domain = v),
                ),
                _dd(
                  t('Lieu', 'المكان'),
                  city,
                  offers.map((o) => o.city).toSet().toList(),
                  (v) => setState(() => city = v),
                ),
              ],
            ),
          ),
          Expanded(
            child: list.isEmpty
                ? Center(child: Text(t('Aucune offre trouvee', 'لا توجد عروض')))
                : ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (_, i) => OfferCard(
                      offer: list[i],
                      status: statusOf(list[i]),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => OfferDetailPage(offer: list[i]),
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
