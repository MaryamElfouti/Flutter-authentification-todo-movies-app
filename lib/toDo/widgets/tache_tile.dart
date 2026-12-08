import 'package:flutter/material.dart';

class TacheTile extends StatelessWidget {
  final String texte;
  final bool isEditing;
  final TextEditingController editController;

  final VoidCallback onModifier;
  final VoidCallback onSupprimer;
  final VoidCallback onEnregistrer;
  final VoidCallback onAnnuler;

  const TacheTile({
    super.key,
    required this.texte,
    required this.isEditing,
    required this.editController,
    required this.onModifier,
    required this.onSupprimer,
    required this.onEnregistrer,
    required this.onAnnuler,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 8),
        decoration:BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
        ),


      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F0EB),
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.check_circle_outline,
              color: Color(0xFF254638),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: isEditing
                ? TextField(
              controller: editController,
              autofocus: true,
              decoration: const InputDecoration(
                hintText: 'Modifier la tâche',
                isDense: true,
                border: UnderlineInputBorder(),
              ),
            )
                : Text(
              texte,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Color(0xFF26352D),
              ),
            ),
          ),

          const SizedBox(width: 5),

          if (isEditing) ...[
            IconButton(
              onPressed: onEnregistrer,
              icon: const Icon(
                Icons.check_circle,
                color: Color(0xFF254638),
              ),
              tooltip: 'Enregistrer',
            ),
            IconButton(
              onPressed: onAnnuler,
              icon: const Icon(
                Icons.close,
                color: Colors.grey,
              ),
              tooltip: 'Annuler',
            ),
          ] else ...[
            IconButton(
              onPressed: onModifier,
              icon: const Icon(
                Icons.edit_outlined,
                color: Color(0xFF547C68),
              ),
              tooltip: 'Modifier',
            ),
            IconButton(
              onPressed: onSupprimer,
              icon: const Icon(
                Icons.delete_outline,
                color: Color(0xFFC65B5B),
              ),
              tooltip: 'Supprimer',
            ),
          ],
        ],
      ),
    );
  }
}