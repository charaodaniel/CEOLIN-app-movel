import 'package:flutter/material.dart';
import '../models/trip_model.dart';

class TripHistoryScreen extends StatefulWidget {
  const TripHistoryScreen({super.key});

  @override
  State<TripHistoryScreen> createState() => _TripHistoryScreenState();
}

class _TripHistoryScreenState extends State<TripHistoryScreen> {
  final List<Trip> _trips = [
    Trip(
      name: 'Marcos Oliveira',
      details: '07 Pes, 14:32',
      amount: 'R\$ 24,50',
      imageUrl: 'https://i.pravatar.cc/150?img=12',
    ),
    Trip(
      name: 'Ana Luiza Silva',
      details: '06 Pex, 18:15',
      amount: 'R\$ 12,00',
      imageUrl: 'https://i.pravatar.cc/150?img=49',
    ),
    Trip(
      name: 'Roberto Santos',
      details: '05 Pen, 15:20',
      amount: 'R\$ 45,90',
      imageUrl: 'https://i.pravatar.cc/150?img=32',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Histórico de Viagens'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                _buildDateRangePicker(),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('10 226 - 07/02/26', style: textTheme.titleLarge),
                    Row(
                      children: [
                        OutlinedButton(onPressed: () {}, child: const Text('Registrar')),
                        const SizedBox(width: 8),
                        OutlinedButton(onPressed: () {}, child: const Text('Exportar')),
                      ],
                    )
                  ],
                ),
              ],
            ),
          ),
          const Divider(thickness: 1),
          Expanded(
            child: ListView.builder(
              itemCount: _trips.length,
              itemBuilder: (context, index) {
                final trip = _trips[index];
                return _buildTripTile(trip, textTheme);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {},
              child: const Text('Carregar mais', style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Solicitações',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.comment),
            label: 'Comentários',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.paid),
            label: 'Meu Saldo',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sync),
            label: 'Atualizar',
          ),
        ],
        currentIndex: 0,
        onTap: (index) {},
      ),
    );
  }

  Widget _buildDateRangePicker() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('07/26 - 01/12/26', style: Theme.of(context).textTheme.bodyMedium),
          const Icon(Icons.calendar_today, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildTripTile(Trip trip, TextTheme textTheme) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(trip.imageUrl),
      ),
      title: Text(trip.name, style: textTheme.titleLarge),
      subtitle: Text(trip.details, style: textTheme.bodyMedium),
      trailing: Text(trip.amount, style: textTheme.titleLarge?.copyWith(fontSize: 16)),
    );
  }
}
