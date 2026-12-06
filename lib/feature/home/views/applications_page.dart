import 'package:flutter/material.dart';

import '../../../core/app_state.dart';
import '../widgets/app_badge.dart';

class ApplicationsPage extends StatelessWidget {
  const ApplicationsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t('Mes candidatures', 'ترشحاتي'))),
      body: ValueListenableBuilder<List<Application>>(
        valueListenable: applications,
        builder: (_, list, _) {
          if (list.isEmpty) {
            return Center(
              child: Text(t('Aucune candidature', 'لا توجد ترشحات')),
            );
          }
          return ListView(
            children: list.reversed.map((a) {
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: ExpansionTile(
                  title: Text(
                    a.offer.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('${a.ref} • ${a.offer.company}'),
                  trailing: AppBadge(a.status.label, a.status.color),
                  childrenPadding: const EdgeInsets.all(12),
                  children: [
                    ...a.history.map(
                      (h) => ListTile(
                        dense: true,
                        leading: Icon(
                          Icons.circle,
                          size: 12,
                          color: h.$1.color,
                        ),
                        title: Text(h.$1.label),
                        trailing: Text(fmt(h.$2)),
                      ),
                    ),
                    if (!a.status.isFinal)
                      Wrap(
                        spacing: 8,
                        children: AppStatus.values
                            .where((s) => s.index > a.status.index)
                            .map(
                              (s) => ActionChip(
                                label: Text(s.label),
                                onPressed: () => changeStatus(a, s),
                              ),
                            )
                            .toList(),
                      ),
                  ],
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
