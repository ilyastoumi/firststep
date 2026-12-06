import 'package:flutter/material.dart';

import '../../../core/app_state.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(t('Profil et parametres', 'الملف والإعدادات')),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Center(
            child: Center(
              child: CircleAvatar(
                radius: 36,
                backgroundImage: AssetImage('assets/IMAGE/logo.png'),
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Center(
            child: Text(
              'ILYAS TOUMI',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          ),
          Center(
            child: Text(t('Informatique 3e annee', 'إعلام آلي السنة الثالثة')),
          ),
          const SizedBox(height: 24),
          Text(
            t('Langue', 'اللغة'),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: false, label: Text('Francais')),
              ButtonSegment(value: true, label: Text('العربية')),
            ],
            selected: {isArabic.value},
            onSelectionChanged: (s) => isArabic.value = s.first,
          ),
          const SizedBox(height: 16),
          Text(
            t('Theme', 'المظهر'),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          SegmentedButton<ThemeMode>(
            segments: [
              ButtonSegment(
                value: ThemeMode.light,
                label: Text(t('Clair', 'فاتح')),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                label: Text(t('Sombre', 'داكن')),
              ),
            ],
            selected: {themeMode.value},
            onSelectionChanged: (s) => themeMode.value = s.first,
          ),
          const SizedBox(height: 16),
          Text(
            t('Mes competences', 'مهاراتي'),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const Wrap(
            spacing: 8,
            children: [
              Chip(label: Text('Flutter')),
              Chip(label: Text('SQL')),
              Chip(label: Text('UML')),
            ],
          ),
          const SizedBox(height: 16),
          ListTile(
            title: Text(t('A propos', 'حول التطبيق')),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showAboutDialog(
              context: context,
              applicationName: 'FirstStep',
              applicationVersion: '1.0.0',
            ),
          ),
        ],
      ),
    );
  }
}
