import 'package:app3_dbe6_isep/core/models/entreprise.dart';
import 'package:app3_dbe6_isep/core/services/api_service.dart';
import 'package:flutter/material.dart';

class PageAcceuil extends StatefulWidget {
  const PageAcceuil({super.key});

  @override
  State<PageAcceuil> createState() => _PageAcceuilState();
}

class _PageAcceuilState extends State<PageAcceuil> {
  List<Entreprise> _entreprises = [];
  String? erreur;
  bool estEnChargement = false;

  @override
  void initState() {
    super.initState();
    _chargerEntreprises();
  }

  Future<void> _chargerEntreprises() async {
    setState(() {
      estEnChargement = true;
      erreur = null;
    });

    try {
      final resultatRecu = await ApiService.fetchAllEntreprises();
      debugPrint('résultat reçu : ${resultatRecu.length} entreprises');
      setState(() {
        _entreprises = resultatRecu;
        estEnChargement = false;
      });
    } catch (e) {
      print('erreur lors du chargement des entreprises : $e');
      setState(() {
        erreur = 'Erreur lors du chargement des données';
        estEnChargement = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (estEnChargement) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (erreur != null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Accueil')),
        body: Center(
          child: Text(
            'Erreur : $erreur',
            style: const TextStyle(color: Colors.red, fontSize: 18),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Accueil")),
      body: RefreshIndicator(
        onRefresh: _chargerEntreprises,
        child: ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: _entreprises.length,
          itemBuilder: (context, index) {
            final entreprise = _entreprises[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                leading: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: entreprise.administrateurDeLEntreprise
                          ? Colors.amber
                          : Colors.red,
                      width: 3,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 28,
                    backgroundImage: NetworkImage(
                      "https://i.pravatar.cc/150?img=${entreprise.id}",
                    ),
                  ),
                ),
                title: Text(
                  entreprise.responsableEntreprise,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${entreprise.posteOccupe} • ${entreprise.nomEntreprise}',
                      style: const TextStyle(fontSize: 13),
                    ),
                    Text(
                      entreprise.adresseEntreprise,
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
                trailing: entreprise.administrateurDeLEntreprise
                    ? const Tooltip(
                        message: 'Administrateur',
                        child: Icon(Icons.verified, color: Colors.amber),
                      )
                    : null,
                isThreeLine: true,
              ),
            );
          },
        ),
      ),
    );
  }
}
