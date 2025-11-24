import 'package:flutter/material.dart';
import '../models/produit.dart';

class AjouterProduitDialog extends StatefulWidget {
  final Produit? produit;
  final Function(Produit) onSauvegarder;

  const AjouterProduitDialog({
    super.key,
    this.produit,
    required this.onSauvegarder,
  });

  @override
  State<AjouterProduitDialog> createState() => _AjouterProduitDialogState();
}

class _AjouterProduitDialogState extends State<AjouterProduitDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _quantiteController = TextEditingController();
  final _prixController = TextEditingController();
  String _categorieSelectionnee = 'Fruits';

  final List<String> _categories = [
    'Fruits',
    'Légumes',
    'Viande',
    'Produits Laitiers',
    'Épicerie',
    'Boissons',
    'Autre'
  ];

  @override
  void initState() {
    super.initState();
    if (widget.produit != null) {
      _nomController.text = widget.produit!.nom;
      _quantiteController.text = widget.produit!.quantite.toString();
      _prixController.text = widget.produit!.prix.toString();
      _categorieSelectionnee = widget.produit!.categorie;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.produit == null ? 'Ajouter un produit' : 'Modifier le produit'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildTextField(
                controller: _nomController,
                label: 'Nom du produit',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer un nom';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _quantiteController,
                      label: 'Quantité',
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Veuillez entrer une quantité';
                        }
                        if (int.tryParse(value) == null) {
                          return 'Quantité invalide';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTextField(
                      controller: _prixController,
                      label: 'Prix (\$)',
                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Veuillez entrer un prix';
                        }
                        if (double.tryParse(value) == null) {
                          return 'Prix invalide';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildCategorieDropdown(),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Annuler'),
        ),
        ElevatedButton(
          onPressed: _sauvegarder,
          child: const Text('Sauvegarder'),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
      ),
      keyboardType: keyboardType,
      validator: validator,
    );
  }

  Widget _buildCategorieDropdown() {
    return DropdownButtonFormField<String>(
      value: _categorieSelectionnee,
      decoration: InputDecoration(
        labelText: 'Catégorie',
        border: OutlineInputBorder(),
      ),
      items: _categories.map((categorie) {
        return DropdownMenuItem(
          value: categorie,
          child: Text(categorie),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          _categorieSelectionnee = value!;
        });
      },
    );
  }

  void _sauvegarder() {
    if (_formKey.currentState!.validate()) {
      final produit = Produit(
        id: widget.produit?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        nom: _nomController.text,
        quantite: int.parse(_quantiteController.text),
        prix: double.parse(_prixController.text),
        categorie: _categorieSelectionnee,
        estAchete: widget.produit?.estAchete ?? false,
      );
      
      widget.onSauvegarder(produit);
      Navigator.of(context).pop();
    }
  }

  @override
  void dispose() {
    _nomController.dispose();
    _quantiteController.dispose();
    _prixController.dispose();
    super.dispose();
  }
}