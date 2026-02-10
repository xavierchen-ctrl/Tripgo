import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:voyage_flow/features/expenses/data/models/expense_model.dart';

abstract class ExpenseFirebaseDataSource {
  Future<List<ExpenseModel>> getAllExpenses();
  Future<void> addExpense(ExpenseModel expense);
  Future<void> updateExpense(ExpenseModel expense);
  Future<void> deleteExpense(String id);
  Stream<List<ExpenseModel>> watchExpenses();
}

class ExpenseFirebaseDataSourceImpl implements ExpenseFirebaseDataSource {
  final FirebaseFirestore _firestore;
  static const String _collection = 'expenses';

  ExpenseFirebaseDataSourceImpl(this._firestore);

  @override
  Future<List<ExpenseModel>> getAllExpenses() async {
    final snapshot = await _firestore.collection(_collection).get();
    return snapshot.docs.map((doc) {
      final data = doc.data();
      data['id'] = doc.id;
      return ExpenseModel.fromJson(data);
    }).toList();
  }

  @override
  Future<void> addExpense(ExpenseModel expense) async {
    await _firestore.collection(_collection).doc(expense.id).set(expense.toJson());
  }

  @override
  Future<void> updateExpense(ExpenseModel expense) async {
    await _firestore.collection(_collection).doc(expense.id).update(expense.toJson());
  }

  @override
  Future<void> deleteExpense(String id) async {
    await _firestore.collection(_collection).doc(id).delete();
  }

  @override
  Stream<List<ExpenseModel>> watchExpenses() {
    return _firestore.collection(_collection).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return ExpenseModel.fromJson(data);
      }).toList();
    });
  }
}
