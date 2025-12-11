import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:note_pad/widgets/header.dart';

class NoteListPage extends StatefulWidget {
  const NoteListPage({super.key});

  @override
  State<NoteListPage> createState() => _NoteListPageState();
}

class _NoteListPageState extends State<NoteListPage> {
   final CollectionReference _notesRef = FirebaseFirestore.instance.collection('notes');
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(
        title: "My Notes",
        secondIcon: Icons.search,
        thirdIcon: Icons.menu,
      ),
      body: Center(
        child: Text(
          "No notes yet. Tap the + button to create one!",
          style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
          textAlign: TextAlign.center,
        ),
      ),

    );
  
  }
  
}