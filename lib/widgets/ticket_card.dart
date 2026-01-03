import 'package:flutter/material.dart';
import '../core/constants.dart';

class TicketCard extends StatelessWidget {
  final Map<String, dynamic> ticketData;

  const TicketCard({super.key, required this.ticketData});

  @override
  Widget build(BuildContext context) {
    final trajet = ticketData['trajets']; 
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildLocationColumn(trajet['depart'], "Départ"),
              _buildLocationColumn(trajet['arrivee'], "Arrivée"),
            ],
          ),
          const Divider(height: 40, thickness: 1, color: Colors.grey),
          _buildInfoRow("Ticket N°", "000${ticketData['id']}"),
          _buildInfoRow("Passager", ticketData['nom']),
          _buildInfoRow("Heure de départ", trajet['heure_depart']),
          _buildInfoRow("Total payé", "${trajet['prix']} \$"),
          const SizedBox(height: 10),
          const Text("EN COURS", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
          const Spacer(),
          const Divider(height: 30, thickness: 1, color: Colors.grey),
          const Icon(Icons.qr_code_2, size: 100, color: SafariColors.primaryDark),
        ],
      ),
    );
  }

  Widget _buildLocationColumn(String city, String label) {
    return Column(
      children: [
        Text(city, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: SafariColors.primaryDark)),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}