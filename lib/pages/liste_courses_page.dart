import 'package:flutter/material.dart';
import '../models/produit.dart';
import '../widgets/produit_card.dart';
import '../widgets/ajouter_produit_dialog.dart';
import '../widgets/statistiques_panel.dart';

class ListeCoursesPage extends StatefulWidget {
  const ListeCoursesPage({super.key});

  @override
  State<ListeCoursesPage> createState() => _ListeCoursesPageState();
}

class _ListeCoursesPageState extends State<ListeCoursesPage> {
  final List<Produit> _produits = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ma Liste de Courses'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFiltres,
          ),
        ],
      ),
      body: Column(
        children: [
          // Statistiques
          StatistiquesPanel(produits: _produits),
          
          // Liste des produits
          Expanded(
            child: _produits.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    itemCount: _produits.length,
                    itemBuilder: (context, index) {
                      final produit = _produits[index];
                      return ProduitCard(
                        produit: produit,
                        onSupprimer: () => _supprimerProduit(produit.id),
                        onModifier: () => _modifierProduit(produit),
                        onAcheteChange: (value) => _toggleAchete(produit.id, value),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _ajouterProduit,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Aucun produit dans la liste',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Appuyez sur le + pour ajouter un produit',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  void _ajouterProduit() {
    showDialog(
      context: context,
      builder: (context) => AjouterProduitDialog(
        onSauvegarder: (produit) {
          setState(() {
            _produits.add(produit);
          });
          _showSnackbar('Produit ajouté avec succès!');
        },
      ),
    );
  }

  void _modifierProduit(Produit produit) {
    showDialog(
      context: context,
      builder: (context) => AjouterProduitDialog(
        produit: produit,
        onSauvegarder: (nouveauProduit) {
          setState(() {
            final index = _produits.indexWhere((p) => p.id == produit.id);
            if (index != -1) {
              _produits[index] = nouveauProduit;
            }
          });
          _showSnackbar('Produit modifié avec succès!');
        },
      ),
    );
  }

  void _supprimerProduit(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmer la suppression'),
        content: const Text('Êtes-vous sûr de vouloir supprimer ce produit?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _produits.removeWhere((p) => p.id == id);
              });
              Navigator.of(context).pop();
              _showSnackbar('Produit supprimé!');
            },
            child: const Text('Supprimer', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _toggleAchete(String id, bool value) {
    setState(() {
      final index = _produits.indexWhere((p) => p.id == id);
      if (index != -1) {
        _produits[index] = _produits[index].copyWith(estAchete: value);
      }
    });
  }

  void _showFiltres() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('Tous les produits'),
                onTap: () {
                  // Implémenter le filtrage
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Produits non achetés'),
                onTap: () {
                  // Implémenter le filtrage
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Produits achetés'),
                onTap: () {
                  // Implémenter le filtrage
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}