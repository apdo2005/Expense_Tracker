import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:gaybi/models/expence_model.dart';

class FirebaseDatabase {
  static final db = FirebaseFirestore.instance;
  Stream<List<Expence>> getExpences() {
    final userid = FirebaseAuth.instance.currentUser?.uid;

    if (userid == null) {
      throw 'No user Logged in';
    }
    final userscollection = db.collection('users');
    final currentuserdoc = userscollection.doc(userid);
    final trackerscollection = currentuserdoc.collection('trackers');
    final trackersdatastram = trackerscollection.snapshots();
    final trackersstream = trackersdatastram.map((q) {
      final trackerdoc = q.docs;
      //  final  trackers=trackerdoc.map((e){
      //     final trackermap=e.data();
      //     return Expence.fromMap(trackermap);
      //  });
      final trackers = trackerdoc.map((e) {
        final trackermap = e.data();
        trackermap['id'] = e.id;
        return Expence.fromMap(trackermap);
      });

      return trackers.toList();
    });
    return trackersstream;
  }

   Future<void> addExpense(Expence expense) async {
    final userid = FirebaseAuth.instance.currentUser?.uid;
    if (userid == null || userid.isEmpty) {
      throw 'No user Logged in';
    }
    final userscollection = db.collection('users');
    final currentuserdoc = userscollection.doc(userid);
    final trackerscollection = currentuserdoc.collection('trackers');
    final refd = trackerscollection.doc();
    expense.id = refd.id;
    refd.set(expense.toMap());
    //await trackerscollection.add(expense.toMap());
  }

    Future<void> updateExpense(Expence exp) async {
    final userid = FirebaseAuth.instance.currentUser?.uid;
    if (userid == null || userid.isEmpty) {
      throw 'No user Logged in';
    }
    final userscollection = db.collection('users');
    final currentuserdoc = userscollection.doc(userid);
    final trackerscollection = currentuserdoc.collection('trackers');
    //  final refd=trackerscollection.doc(exp.id);
    //  refd.update(exp.toMap());
    await trackerscollection.doc(exp.id).update(exp.toMap());
     
  }
    Future<void> deleteExpense(String id) async {
    final userid = FirebaseAuth.instance.currentUser?.uid;
    if (userid == null || userid.isEmpty) {
      throw 'No user Logged in';
    }
    final userscollection = db.collection('users');
    final currentuserdoc = userscollection.doc(userid);
    final trackerscollection = currentuserdoc.collection('trackers');
    await trackerscollection.doc(id).delete();
  }
  Future<void>clearAll()async{
    final userid = FirebaseAuth.instance.currentUser?.uid;
    if (userid == null || userid.isEmpty) {
      throw 'No user Logged in';
    }
    final userscollection = db.collection('users');
    final currentuserdoc = userscollection.doc(userid);
    final trackerscollection = currentuserdoc.collection('trackers');
    await trackerscollection.get().then((value) {
      for (var doc in value.docs) {
        doc.reference.delete();
      }
    });
  }
}
