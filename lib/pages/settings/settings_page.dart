import 'package:flutter/material.dart';

import '../../widgets/page_card.dart';
import '../../widgets/settings_tile.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageCard(
      title: 'Ρυθμίσεις',
      child: ListView(
        children: const [
          SettingsTile(
            icon: Icons.storefront_outlined,
            title: 'Στοιχεία Επιχείρησης',
            subtitle: 'Όνομα, ΑΦΜ, διεύθυνση, στοιχεία επικοινωνίας',
          ),
          SizedBox(height: 12),
          SettingsTile(
            icon: Icons.palette_outlined,
            title: 'Εμφάνιση',
            subtitle: 'Theme, χρώματα και προσαρμογή περιβάλλοντος',
          ),
          SizedBox(height: 12),
          SettingsTile(
            icon: Icons.security_outlined,
            title: 'Ασφάλεια',
            subtitle: 'Κωδικός πρόσβασης και δικαιώματα χρηστών',
          ),
          SizedBox(height: 12),
          SettingsTile(
            icon: Icons.backup_outlined,
            title: 'Backup Δεδομένων',
            subtitle: 'Αντίγραφα ασφαλείας και επαναφορά',
          ),
        ],
      ),
    );
  }
}