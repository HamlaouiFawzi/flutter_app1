import 'package:flutter/material.dart';
import '../models/produit.dart';

class StatistiquesPanel extends StatelessWidget {
  final List<Produit> produits;

  const StatistiquesPanel({super.key, required this.produits});

  @override
  Widget build(BuildContext context) {
    final produitsAchetes = produits.where((p) => p.estAchete).length;
    final totalAchete = produits
        .where((p) => p.estAchete)
        .fold(0.0, (sum, p) => sum + p.total);
    final totalGeneral = produits.fold(0.0, (sum, p) => sum + p.total);

    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Statistiques',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildStatItem('Produits total', produits.length.toString()),
            _buildStatItem('Produits achetés', '$produitsAchetes/${produits.length}'),
            _buildStatItem('Total acheté', '\$${totalAchete.toStringAsFixed(2)}'),
            _buildStatItem('Total général', '\$${totalGeneral.toStringAsFixed(2)}'),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: produits.isEmpty ? 0 : produitsAchetes / produits.length,
              backgroundColor: Colors.grey[300],
              color: Colors.green,
            ),
            const SizedBox(height: 8),
            Text(
              '${((produits.isEmpty ? 0 : produitsAchetes / produits.length) * 100).toStringAsFixed(1)}% complété',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}