import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

/// Immutable demo document displayed in the Cloud Firestore demo list.
class FirestoreDemoItem extends Equatable {
  /// Creates a [FirestoreDemoItem].
  const FirestoreDemoItem({
    required this.id,
    required this.title,
    required this.note,
  });

  /// Document ID.
  final String id;

  /// Item title.
  final String title;

  /// Item note/body.
  final String note;

  @override
  List<Object?> get props => [id, title, note];
}

/// Demo `cloud_firestore` service simulating adding and reading documents locally.
///
/// No live Firestore database is contacted unless [useLiveFirebase] is enabled
/// after calling `Firebase.initializeApp()`.
class FirestoreDemoService {
  /// Creates a [FirestoreDemoService].
  FirestoreDemoService({this.useLiveFirebase = false});

  /// Whether to write to [FirebaseFirestore.instance].
  final bool useLiveFirebase;

  final List<FirestoreDemoItem> _demoItems = <FirestoreDemoItem>[];
  int _nextId = 1;

  /// Adds a document with [title] and [note] and returns the updated list.
  Future<List<FirestoreDemoItem>> addData({
    required String title,
    required String note,
  }) async {
    final trimmedTitle = title.trim();
    final trimmedNote = note.trim();
    if (trimmedTitle.isEmpty) {
      throw ArgumentError.value(title, 'title', 'Title cannot be empty.');
    }

    if (useLiveFirebase) {
      final docRef = await FirebaseFirestore.instance.collection('items').add({
        'title': trimmedTitle,
        'note': trimmedNote,
      });
      _demoItems.insert(
        0,
        FirestoreDemoItem(
          id: docRef.id,
          title: trimmedTitle,
          note: trimmedNote,
        ),
      );
      return List<FirestoreDemoItem>.unmodifiable(_demoItems);
    }

    _demoItems.insert(
      0,
      FirestoreDemoItem(
        id: 'doc_${_nextId++}',
        title: trimmedTitle,
        note: trimmedNote,
      ),
    );
    return List<FirestoreDemoItem>.unmodifiable(_demoItems);
  }
}
