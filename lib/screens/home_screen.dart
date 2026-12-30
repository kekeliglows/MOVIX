import 'package:flutter/material.dart';
import '../app/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 850;

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(isDesktop),
                  _buildHero(isDesktop),
                  _buildSectionTitle('Tendances du moment'),
                  _buildMediaList(isDesktop),
                  _buildSectionTitle('Dernières nouveautés'),
                  _buildMediaList(isDesktop),
                  const SizedBox(height: 50),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // BARRE DE NAVIGATION
  Widget _buildHeader(bool isDesktop) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 20,
      ),
      child: Row(
        children: [
          const Text(
            'MOVIX',
            style: TextStyle(
              color: AppTheme.accent,
              fontSize: 27,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
            ),
          ),

          const SizedBox(width: 45),

          if (isDesktop) ...[
            _navItem('Accueil', true),
            _navItem('Anime', false),
            _navItem('Films', false),
            _navItem('Séries', false),
          ],

          const Spacer(),

          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),

          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),
    );
  }

  Widget _navItem(String title, bool selected) {
    return Padding(
      padding: const EdgeInsets.only(right: 25),
      child: Text(
        title,
        style: TextStyle(
          color: selected ? Colors.white : Colors.white60,
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          fontSize: 15,
        ),
      ),
    );
  }

  // GRANDE BANNIÈRE
  Widget _buildHero(bool isDesktop) {
    return Container(
      width: double.infinity,
      height: isDesktop ? 390 : 310,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF381322),
            Color(0xFF17121F),
            Color(0xFF090B10),
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: 25,
            top: 25,
            child: Icon(
              Icons.movie_filter_outlined,
              size: isDesktop ? 190 : 120,
              color: Colors.white.withValues(alpha: 0.06),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'BIENVENUE SUR MOVIX',
                  style: TextStyle(
                    color: AppTheme.accent,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),

                const SizedBox(height: 15),

                const Text(
                  'Votre univers cinématographique.',
                  style: TextStyle(
                    fontSize: 30,
                    height: 1.2,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  'Découvrez des anime, films et séries.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 22),

                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Explorer'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.accent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TITRES DES SECTIONS
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 35, 24, 18),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  // CARTES DE CONTENUS TEMPORAIRES
  Widget _buildMediaList(bool isDesktop) {
    final items = [
      'Anime',
      'Films',
      'Séries',
      'Action',
      'Aventure',
    ];

    return SizedBox(
      height: 190,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Container(
            width: isDesktop ? 155 : 135,
            margin: const EdgeInsets.only(right: 14),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.local_movies_outlined,
                  size: 45,
                  color: AppTheme.accent.withValues(alpha: 0.8),
                ),
                const SizedBox(height: 12),
                Text(
                  items[index],
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}