import 'package:flutter/material.dart';

import '../services/stockage_service.dart';
import '../widgets/tache_tile.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final StockageService _stockage = StockageService();
  final TextEditingController _controller = TextEditingController();//controler le texte de la nouvelle tache
  final TextEditingController _editController = TextEditingController();//controler le texte de la tache modifiée

  List<String> _taches = [];
  int? _indexModification; //variable stocke l'index de la tache entrain de se modifier

  @override
  void initState() {
    super.initState();
    _charger();
  }

  Future<void> _charger() async {
    final taches = await _stockage.chargerTaches();

    if (!mounted) return;

    setState(() {
      _taches = taches;
    });
  }

  void _ajouter() {
    final texte = _controller.text.trim();

    if (texte.isEmpty) return;

    setState(() {
      _taches.add(texte);
      _controller.clear();
    });

    _stockage.sauvegarderTaches(_taches);
  }

  void _supprimer(int index) {
    setState(() {
      _taches.removeAt(index);

      if (_indexModification == index) {
        _indexModification = null;
        _editController.clear();
      } else if (_indexModification != null &&
          _indexModification! > index) {
        _indexModification = _indexModification! - 1;
      }
    });

    _stockage.sauvegarderTaches(_taches);
  }

  // Commencer la modification
  void _modifier(int index) {
    setState(() {
      _indexModification = index;
      _editController.text = _taches[index];
    });
  }

  // Enregistrer la modification
  void _enregistrerModification(int index) {
    final nouveauTexte = _editController.text.trim();//stocker le nv texte

    if (nouveauTexte.isEmpty) return;

    setState(() {
      _taches[index] = nouveauTexte;//changer le texte déja existé par le nouveau texte
      _indexModification = null;//aprés avoir modifier éliminer alors l'index de modification pour que l'application sache que la modification est deja faite
      _editController.clear();
    });

    _stockage.sauvegarderTaches(_taches);
  }

  // Annuler la modification
  void _annulerModification() {
    setState(() {
      _indexModification = null;
      _editController.clear();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _editController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F3),

      appBar: AppBar(
        title: const Text(
          'My Tasks',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 22,
          ),
        ),
        backgroundColor: const Color(0xFF254638),
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),

      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(22, 8, 22, 10),
            decoration: const BoxDecoration(
              color: Color(0xFF254638),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Organize your day',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${_taches.length} task(s) in your list',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),

          // Ajouter une tâche
          Padding(
            padding: const EdgeInsets.all(18),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.add_task,
                    color: Color(0xFF254638),
                    size: 26,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: const InputDecoration(
                        hintText: 'Ajouter une nouvelle tâche...',
                        border: InputBorder.none,
                      ),
                      onSubmitted: (_) => _ajouter(),
                    ),
                  ),
                  IconButton(
                    onPressed: _ajouter,
                    icon: const Icon(
                      Icons.add_circle,
                      color: Color(0xFF254638),
                      size: 32,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Liste des tâches
          Expanded(
            child: _taches.isEmpty
                ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.checklist_rounded,
                    size: 75,
                    color: Color(0xFFB8C7BD),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No tasks yet!',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF254638),
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Add your first task above.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 5,
              ),
              itemCount: _taches.length,
              itemBuilder: (context, i) {
                return Center(
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.88,
                    child: TacheTile(
                      texte: _taches[i],
                      isEditing: _indexModification == i,
                      editController: _editController,
                      onModifier: () => _modifier(i),
                      onSupprimer: () => _supprimer(i),
                      onEnregistrer: () => _enregistrerModification(i),
                      onAnnuler: _annulerModification,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}