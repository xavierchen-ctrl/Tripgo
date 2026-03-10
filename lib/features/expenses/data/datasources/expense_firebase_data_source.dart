import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:voyage_flow/features/expenses/data/models/expense_model.dart';

abstract class ExpenseFirebaseDataSource {
  Future<List<ExpenseModel>> getAllExpenses(String tripId);
  Future<void> addExpense(ExpenseModel expense);
  Future<void> updateExpense(ExpenseModel expense);
  Future<void> deleteExpense(String id);
  Stream<List<ExpenseModel>> watchExpenses(String tripId);
}

class ExpenseFirebaseDataSourceImpl implements ExpenseFirebaseDataSource {
  final FirebaseFirestore _firestore;
  static const String _collection = 'expenses';

  ExpenseFirebaseDataSourceImpl(this._firestore);

  @override
  Future<List<ExpenseModel>> getAllExpenses(String tripId) async {
    try {
      print('Fetching expenses for trip: $tripId');
      final snapshot = await _firestore
          .collection(_collection)
          .where('tripId', isEqualTo: tripId)
          .get();
      
      final expenses = snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return ExpenseModel.fromJson(data);
      }).toList();
      
      // 在客户端排序，避免需要Firestore索引
      expenses.sort((a, b) => a.date.compareTo(b.date));
      print('Loaded ${expenses.length} expenses');
      return expenses;
    } catch (e) {
      print('Error getting expenses: $e');
      throw Exception('Failed to get expenses: $e');
    }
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
  Stream<List<ExpenseModel>> watchExpenses(String tripId) {
    return _firestore
        .collection(_collection)
        .where('tripId', isEqualTo: tripId)
        .snapshots()
        .map((snapshot) {
      final expenses = snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return ExpenseModel.fromJson(data);
      }).toList();
      
      // 在客户端排序
      expenses.sort((a, b) => a.date.compareTo(b.date));
      return expenses;
    });
  }
}
