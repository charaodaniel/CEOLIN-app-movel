
import 'package:flutter/material.dart';
import 'package:myapp/theme.dart';

class PassengerHomeScreen extends StatefulWidget {
  const PassengerHomeScreen({super.key});

  @override
  State<PassengerHomeScreen> createState() => _PassengerHomeScreenState();
}

class _PassengerHomeScreenState extends State<PassengerHomeScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'CEOLIN',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryGreen,
              ),
            ),
            Text(
              'Mobilidade Urbana',
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              // TODO: Replace with user image
              backgroundImage: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuDT-3d3soiRli1ThdzNBVNiLateLFdSDQOVyIQoezbnVmqcNmYdg1rBuLPI-SU15RlexDKUk-UZ0w57QNr9X56GG2heBg7hXEHg2zGuG3x0mcMyroe95Kd85uE-ApYx9FNxViCs7sqYfGAu9I1VShP7YvnYYcTMOA1DxSB5e4lqq5iCp9g4KV6ztyFJmKfqWcHIQT_rO_hz_lX_J2HTKPxAYQzyCfYsXCxpQ2ZO53JEkgljWhyC9PDXBp3ZF_b_SkQ3gKsIafik13E'),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Onde vamos hoje?',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'Solicite uma corrida agora ou agende para mais tarde.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            // Ride request card
            _buildRideRequestCard(context),
            const SizedBox(height: 24),
            // Nearby drivers
            _buildNearbyDrivers(context),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Início',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history_outlined),
            activeIcon: Icon(Icons.history),
            label: 'Atividade',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            activeIcon: Icon(Icons.chat_bubble),
            label: 'Mensagens',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }

  Widget _buildRideRequestCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          // TODO: Add toggle for local/intercity
          const SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.my_location, color: AppTheme.primaryGreen),
              hintText: 'Local de partida',
              filled: true,
              fillColor: Theme.of(context).scaffoldBackgroundColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.location_on, color: AppTheme.primaryBlue),
              hintText: 'Para onde você vai?',
              filled: true,
              fillColor: Theme.of(context).scaffoldBackgroundColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryGreen,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Ver Motoristas'),
          ),
        ],
      ),
    );
  }

  Widget _buildNearbyDrivers(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Motoristas Próximos',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        // Driver list
        _buildDriverTile(
          context,
          name: 'Carlos Alberto',
          car: 'Toyota Corolla • Branco',
          rating: 4.9,
          eta: '3 min de distância',
          imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAWkQqSNEJmxA0Lu6yrsivKaG-lwgzW4-cf94Xap2tej1HKcQXEtab81auaW2eIvJBqiBO7ueKefiPfEu3FjPci8rdJYDL2uPY9yh9hJCBg7PiW-31-WT7rVexhMdbLzvvoYJYS0fZKLGRp3o0F9yTAJZAEWfxO0UVK_cpuRn1LCS3Spdt1D0iK8hp4gkI1-S6LbWKioUIQ6pYwZjuQ83vtW3B6rj5mLTnKBTmEaKFLYKgl6B0AZkbZW7RV1vXiYMiatWC9aQS8DJM',
        ),
        const SizedBox(height: 12),
        _buildDriverTile(
          context,
          name: 'Mariana Santos',
          car: 'Hyundai HB20 • Prata',
          rating: 5.0,
          eta: '5 min de distância',
          imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDubtv5GMg39IKkbjj_4-6pRdOgIQiVRQW2-0Dd_RUpAjU0LgQPhuJpQiLnQMOIEuelQ1fzaiCnyT2pqvgd7MPqTyFSBqvVPWcK3DaINR2d1qEr_KFljqZrGbjULg6ZWyXAuEGOX99vWT5UjJsBQo_LMIgnnBI1cyd6qU9psFwNIpFQBcw0GAxiWM063o8rd5CeyH3RmWzemjQCAxjArHpTwsNUfq-7WfAHl-5upE0G-YexcVHmETraG9oedXD_vjQIVY-DJv3olak',
        ),
      ],
    );
  }

  Widget _buildDriverTile(BuildContext context, {required String name, required String car, required double rating, required String eta, required String imageUrl}) {
    return Container(
       padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
         boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: NetworkImage(imageUrl),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 2),
                Text(car, style: Theme.of(context).textTheme.bodySmall),
                 const SizedBox(height: 4),
                Text(eta, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppTheme.primaryGreen)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 16),
                  const SizedBox(width: 4),
                  Text(rating.toString(), style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
