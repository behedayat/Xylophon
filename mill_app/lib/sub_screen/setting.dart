import 'package:flutter/material.dart';

import '../widgets/auth_background.dart';

class Settings extends StatelessWidget {
  static const String id = '/settings';

  const Settings({super.key});

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,

      body: AuthBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  "Settings",
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                _item(
                  context,
                  icon: Icons.person,
                  title: "Account",
                ),

                _item(
                  context,
                  icon: Icons.lock,
                  title: "Privacy",
                ),

                _item(
                  context,
                  icon: Icons.notifications,
                  title: "Notifications",
                ),

                _item(
                  context,
                  icon: Icons.palette,
                  title: "Appearance",
                ),

                _item(
                  context,
                  icon: Icons.info,
                  title: "About",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _item(BuildContext context,
      {required IconData icon, required String title}) {

    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),

      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.primary.withOpacity(0.12),
        ),
      ),

      child: Row(
        children: [

          Icon(
            icon,
            color: theme.colorScheme.primary,
          ),

          const SizedBox(width: 12),

          Text(
            title,
            style: theme.textTheme.bodyMedium,
          ),

          const Spacer(),

          Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: theme.colorScheme.onSurface.withOpacity(0.4),
          ),
        ],
      ),
    );
  }
}