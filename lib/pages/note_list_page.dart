import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:note_pad/model/model.dart';
import 'package:note_pad/pages/write_page.dart';
import 'package:note_pad/widgets/header.dart';

class NoteListPage extends StatefulWidget {
  const NoteListPage({super.key});

  @override
  State<NoteListPage> createState() => _NoteListPageState();
}

class _NoteListPageState extends State<NoteListPage> {
  final CollectionReference _notesRef = FirebaseFirestore.instance.collection(
    'notes',
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(
        title: "My Notes",
        secondIcon: Icons.search,
        thirdIcon: Icons.menu,
      ),
      body: StreamBuilder(
        stream: _notesRef.orderBy('timestamp', descending: true).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text("Something went wrong"));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.requireData;

          if (data.size == 0) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.note_alt_outlined, size: 64, color: Colors.grey),
                  SizedBox(height: 8),
                  Text(
                    "No notes yet. Tap the + button to create one!",
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: data.size,
            itemBuilder: (context, index) {
              // Convert Firestore data → Model
              final doc = data.docs[index];
              final note = ListOfNote.fromJson(
                doc.data() as Map<String, dynamic>,
              );
              note.id = doc.id;
            // Display the note (ListTile)
              return ListTile(
                title: Text(
                  note.name,
                  style: const TextStyle(fontSize: 16, color: Colors.black87),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                // Shows short preview of note content
                 subtitle: Text(
                  note.snippet,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                // Edit note on tap
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (context) => WritePage(existingNote: note),
                  ));
                },
                // Delete note
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    _notesRef.doc(note.id).delete();
                  },
                ),
              );
            },
          );
        },
      ),
      // Usually used for the primary action of a screen (like adding a new note in a note-taking app).
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(
            builder: (context) => const WritePage(),
          ));
        },
        foregroundColor: Colors.white,
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add, size: 24),
      ),
    );
  }
}