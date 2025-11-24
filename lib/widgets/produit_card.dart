import 'package:flutter/material.dart';
import '../models/produit.dart';

class ProduitCard extends StatelessWidget {
  final Produit produit;
  final VoidCallback onSupprimer;
  final VoidCallback onModifier;
  final ValueChanged<bool> onAcheteChange;

  const ProduitCard({
    super.key,
    required this.produit,
    required this.onSupprimer,
    required this.onModifier,
    required this.onAcheteChange,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      color: produit.estAchete ? Colors.green[50] : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Checkbox pour marquer comme acheté
            _buildCheckbox(),
            const SizedBox(width: 12),
            
            // Informations du produit
            _buildInfosProduit(),
            const Spacer(),
            
            // Actions
            _buildActions(),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckbox() {
    return Transform.scale(
      scale: 1.3,
      child: Checkbox(
        value: produit.estAchete,
        onChanged: (value) => onAcheteChange(value ?? false),
        shape: CircleBorder(),
        activeColor: Colors.green,
      ),
    );
  }

  Widget _buildInfosProduit() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            produit.nom,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              decoration: produit.estAchete 
                  ? TextDecoration.lineThrough 
                  : TextDecoration.none,
              color: produit.estAchete ? Colors.grey : Colors.black,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${produit.quantite} x \$${produit.prix.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'Total: \$${produit.total.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.blue[700],
            ),
          ),
          Chip(
            label: Text(
              produit.categorie,
              style: const TextStyle(fontSize: 12, color: Colors.white),
            ),
            backgroundColor: _getCategorieColor(produit.categorie),
          ),
        ],
      ),
    );
  }

  Widget _buildActions() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: Icon(Icons.edit, color: Colors.blue),
          onPressed: onModifier,
        ),
        IconButton(
          icon: Icon(Icons.delete, color: Colors.red),
          onPressed: onSupprimer,
        ),
      ],
    );
  }

  Color _getCategorieColor(String categorie) {
    switch (categorie.toLowerCase()) {
      case 'fruits':
        return Colors.green;
      case 'légumes':
        return Colors.lightGreen;
      case 'viande':
        return Colors.red;
      case 'produits laitiers':
        return Colors.yellow[700]!;
      case 'épicerie':
        return Colors.orange;
      default:
        return Colors.blue;
    }
  }
}