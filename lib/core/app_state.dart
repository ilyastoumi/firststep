import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

final themeMode = ValueNotifier<ThemeMode>(ThemeMode.light);
final isArabic = ValueNotifier<bool>(false);
final favorites = ValueNotifier<Set<int>>({});
final applications = ValueNotifier<List<Application>>([]);

String t(String fr, String ar) => isArabic.value ? ar : fr;
String fmt(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

enum AppStatus { sent, review, interview, accepted, refused, cancelled }

extension AppStatusX on AppStatus {
  String get label => switch (this) {
    AppStatus.sent => t('Envoyee', 'مرسلة'),
    AppStatus.review => t("En cours d'examen", 'قيد الدراسة'),
    AppStatus.interview => t('Entretien planifie', 'مقابلة مبرمجة'),
    AppStatus.accepted => t('Acceptee', 'مقبولة'),
    AppStatus.refused => t('Refusee', 'مرفوضة'),
    AppStatus.cancelled => t('Annulee', 'ملغاة'),
  };
  Color get color => switch (this) {
    AppStatus.sent => const Color(0xFF1565C0),
    AppStatus.review => const Color(0xFFED6C02),
    AppStatus.interview => const Color(0xFF6A1B9A),
    AppStatus.accepted => const Color(0xFF2E7D32),
    AppStatus.refused => const Color(0xFFC62828),
    AppStatus.cancelled => const Color(0xFF6B7280),
  };
  bool get isFinal => index >= AppStatus.accepted.index;
}

class Offer {
  final int id;
  final String title, company, domain, city, description;
  final DateTime deadline;
  final bool open;
  final List<String> skills;
  Offer(
    this.id,
    this.title,
    this.company,
    this.domain,
    this.city,
    this.deadline,
    this.description,
    this.skills, {
    this.open = true,
  });
  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'company': company,
    'domain': domain,
    'city': city,
    'deadline': deadline.toIso8601String(),
    'description': description,
    'skills': skills,
    'open': open,
  };

  factory Offer.fromMap(Map m) => Offer(
    m['id'],
    m['title'],
    m['company'],
    m['domain'],
    m['city'],
    DateTime.parse(m['deadline']),
    m['description'],
    List<String>.from(m['skills']),
    open: m['open'],
  );
  // RG1: postulable seulement si Ouverte et date limite non dépassée
  bool get postulable => open && deadline.isAfter(DateTime.now());
}

class Application {
  final String ref;
  final Offer offer;
  AppStatus status = AppStatus.sent;
  final List<(AppStatus, DateTime)> history;
  Application(this.ref, this.offer)
    : history = [(AppStatus.sent, DateTime.now())];
  Map<String, dynamic> toMap() => {
    'ref': ref,
    'offerId': offer.id,
    'status': status.index,
    'history': history
        .map((h) => [h.$1.index, h.$2.toIso8601String()])
        .toList(),
  };
}

// RG2: une offre = un seul favori (toggle)
void toggleFav(int id) {
  final s = {...favorites.value};
  if (!s.remove(id)) s.add(id);
  favorites.value = s;
  _save();
}

// RG3: une offre = une seule candidature
bool hasApplied(Offer o) => applications.value.any(
  (a) => a.offer.id == o.id && a.status != AppStatus.cancelled,
);

AppStatus? statusOf(Offer o) {
  for (final a in applications.value) {
    if (a.offer.id == o.id) return a.status;
  }
  return null;
}

// RG4: référence unique FS-2026-0001
String submitApplication(Offer o) {
  final ref =
      'FS-2026-${(applications.value.length + 1).toString().padLeft(4, '0')}';
  applications.value = [...applications.value, Application(ref, o)];
  _save();
  return ref;
}

// RG5: pas de retour en arrière ; RG6: chaque changement est historisé
void changeStatus(Application a, AppStatus s) {
  if (a.status.isFinal || s.index <= a.status.index) return;
  a.status = s;
  a.history.add((s, DateTime.now()));
  applications.value = [...applications.value];
  _save();
}

// RG6: persistance des favoris et candidatures
void _save() {
  Hive.box('favs').put('ids', favorites.value.toList());
  Hive.box('apps')
      .put('list', applications.value.map((a) => a.toMap()).toList());
}
