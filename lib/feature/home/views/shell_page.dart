import 'package:flutter/material.dart';

import '../../../core/app_state.dart';
import 'home_page.dart';
import 'favorites_page.dart';
import 'applications_page.dart';
import 'profile_page.dart';

class ShellPage extends StatefulWidget {
  const ShellPage({super.key});
  @override
  State<ShellPage> createState() => _ShellPageState();
}

class _ShellPageState extends State<ShellPage> {
  int i = 0;
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([isArabic, themeMode]),
      builder: (_, _) => Scaffold(
        body: IndexedStack(
          index: i,
          children: [
            HomePage(),
            FavoritesPage(),
            ApplicationsPage(),
            ProfilePage(),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: i,
          onDestinationSelected: (v) => setState(() => i = v),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home),
              label: t('Accueil', 'الرئيسية'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.star),
              label: t('Favoris', 'المفضلة'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.assignment),
              label: t('Candidatures', 'ترشحاتي'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.person),
              label: t('Profil', 'الملف'),
            ),
          ],
        ),
      ),
    );
  }
}
