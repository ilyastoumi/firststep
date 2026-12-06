import 'app_state.dart';

import 'package:hive_ce_flutter/hive_flutter.dart';

final _seed = <Offer>[
  Offer(
    1,
    'Stage Développeur Android',
    'TechOran SARL',
    'Informatique',
    'Oran',
    DateTime(2026, 12, 10),
    'Développement d\'une application mobile native.',
    ['Kotlin', 'Room', 'MVVM'],
  ),
  Offer(
    2,
    'Stage Comptabilité',
    'Banque Atlas',
    'Finance',
    'Alger',
    DateTime(2026, 12, 15),
    'Saisie et contrôle des écritures comptables.',
    ['Excel', 'Comptabilité'],
  ),
  Offer(
    3,
    'Stage Marketing digital',
    'MediaPlus',
    'Marketing',
    'Constantine',
    DateTime(2026, 12, 20),
    'Gestion des réseaux sociaux et campagnes.',
    ['SEO', 'Canva'],
  ),
  Offer(
    4,
    'Stage Réseaux',
    'TelNet',
    'Informatique',
    'Oran',
    DateTime(2026, 12, 25),
    'Administration et supervision réseau.',
    ['Cisco', 'Linux'],
  ),
  Offer(
    5,
    'Stage Web Flutter',
    'AppLab',
    'Informatique',
    'Alger',
    DateTime(2026, 12, 30),
    'Interfaces mobiles multiplateformes.',
    ['Flutter', 'Dart'],
  ),
  Offer(
    6,
    'Stage RH',
    'Sonatrach',
    'Ressources humaines',
    'Oran',
    DateTime(2026, 11, 1),
    'Offre clôturée (date limite dépassée).',
    ['Communication'],
    open: false,
  ),
];
List<Offer> offers = [];

Future<void> initDb() async {
  final box = await Hive.openBox('offers');
  if (box.isEmpty) {
    for (final o in _seed) {
      await box.put(o.id, o.toMap());
    }
  }
  offers = box.values.map((e) => Offer.fromMap(Map.from(e as Map))).toList();

  final favs = await Hive.openBox('favs');
  final apps = await Hive.openBox('apps');
  favorites.value = Set<int>.from(favs.get('ids', defaultValue: []));
  applications.value = (apps.get('list', defaultValue: []) as List).map((e) {
    final m = Map.from(e as Map);
    final a = Application(
      m['ref'],
      offers.firstWhere((o) => o.id == m['offerId']),
    );
    a.status = AppStatus.values[m['status']];
    a.history
      ..clear()
      ..addAll(
        (m['history'] as List).map(
          (h) => (AppStatus.values[h[0]], DateTime.parse(h[1])),
        ),
      );
    return a;
  }).toList();
}
