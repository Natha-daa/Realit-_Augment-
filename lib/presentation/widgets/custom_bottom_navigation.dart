// lib/presentation/widgets/custom_bottom_navigation.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:hakkilo/core/themes/app_colors.dart';

class CustomBottomNavigation extends StatelessWidget {
  const CustomBottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();

    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: const Border(
          top: BorderSide(
            color: AppColors.borderLight,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            context: context,
            icon: LucideIcons.home,
            label: 'Accueil',
            isActive: location == '/',
            route: '/',
          ),
          _buildNavItem(
            context: context,
            icon: LucideIcons.bookOpen,
            label: 'Leçons',
            isActive: location.startsWith('/lessons'),
            route: '/lessons',
          ),
          _buildNavItem(
            context: context,
            icon: LucideIcons.camera,
            label: 'Caméra',
            isActive: location == '/camera',
            route: '/camera',
          ),
          _buildNavItem(
            context: context,
            icon: LucideIcons.list,
            label: 'Vocabulaire',
            isActive: location == '/vocabulary',
            route: '/vocabulary',
          ),
          _buildNavItem(
            context: context,
            icon: LucideIcons.settings,
            label: 'Réglages',
            isActive: location == '/settings',
            route: '/settings',
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required bool isActive,
    required String route,
  }) {
    return GestureDetector(
      onTap: () => context.go(route),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? AppColors.primary : AppColors.gray400,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: isActive ? AppColors.primary : AppColors.gray400,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
