import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class AccessScreen extends StatelessWidget {
  const AccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Text(
                'Escolha seu\nAcesso',
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 40),
              _buildAccessItem(
                context,
                icon: Icons.person_outline,
                title: 'Sou Passageiro',
                subtitle: 'Satione viagens e seompante tiraptos',
                onTap: () => context.go('/home'),
                color: Colors.blue.shade800,
              ),
              const SizedBox(height: 20),
              _buildAccessItem(
                context,
                icon: Icons.drive_eta_outlined,
                title: 'Sou Motorista',
                subtitle: 'Carencie corridas e satus ganhos',
                onTap: () => context.go('/driver-panel'),
                color: Colors.red.shade800,
              ),
              const SizedBox(height: 20),
              _buildAccessItem(
                context,
                icon: Icons.headset_mic_outlined,
                title: 'Acesso Atendente',
                subtitle: 'Suporte e depasho de snamacias',
                onTap: () {},
                color: Colors.amber.shade800,
              ),
              const SizedBox(height: 20),
              _buildAccessItem(
                context,
                icon: Icons.admin_panel_settings_outlined,
                title: 'Acesso Administrativo',
                subtitle: 'Gresão completa e nelitories de sittema',
                onTap: () {},
                color: Colors.grey.shade800,
              ),
              const Spacer(),
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: 'Problemas com seu acesso?\n',
                      style: GoogleFonts.poppins(color: Colors.grey, fontSize: 14),
                      children: [
                        TextSpan(
                          text: 'Fale com o suporte',
                          style: GoogleFonts.poppins(
                            color: Colors.blue.shade800,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAccessItem(BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required Color color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withAlpha(26),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.poppins(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
          ],
        ),
      ),
    );
  }
}
