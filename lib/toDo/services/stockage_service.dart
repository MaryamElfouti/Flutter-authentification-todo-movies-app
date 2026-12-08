import 'package:shared_preferences/shared_preferences.dart';

class StockageService {
  static const String _cleTaches = 'taches';//_cleTaches key pour trouver la liste stockée sa valeur est  'taches'

  Future<List<String>> chargerTaches() async {//fonction pour récupérer les taches stockées  il retourne une liste de string, sync est une fct pour utiliser wait
    final prefs = await SharedPreferences.getInstance();// variable où on va stocker le resultat
    return prefs.getStringList(_cleTaches) ?? [];// on demande la récupération des taches stockees ,en utilisant la clé _cleTaches
  }

  Future<void> sauvegarderTaches(List<String> taches) async {//pour stocker la liste dans tele ne retourne rien
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_cleTaches, taches);// d'aprés  ça ou on stocke vraiment la liste
  }
}