import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:voyage_flow/features/itinerary/data/models/itinerary_item_model.dart';

abstract class ItineraryFirebaseDataSource {
  Future<List<ItineraryItemModel>> getAllItineraryItems();
  Future<ItineraryItemModel> getItineraryItemById(String id);
  Future<void> addItineraryItem(ItineraryItemModel item);
  Future<void> updateItineraryItem(ItineraryItemModel item);
  Future<void> deleteItineraryItem(String id);
  Stream<List<ItineraryItemModel>> watchItineraryItems();
}

class ItineraryFirebaseDataSourceImpl implements ItineraryFirebaseDataSource {
  final FirebaseFirestore _firestore;
  static const String _collection = 'itinerary_items';

  ItineraryFirebaseDataSourceImpl(this._firestore);

  @override
  Future<List<ItineraryItemModel>> getAllItineraryItems() async {
    try {
      final snapshot = await _firestore.collection(_collection).get();
      final items = <ItineraryItemModel>[];
      
      for (var doc in snapshot.docs) {
        try {
          final data = doc.data();
          data['id'] = doc.id;
          
          // 清理沒有 tripId 的舊數據
          if (data['tripId'] == null) {
            await _firestore.collection(_collection).doc(doc.id).delete();
            continue;
          }
          
          items.add(ItineraryItemModel.fromJson(data));
        } catch (e) {
          print('Error parsing itinerary item ${doc.id}: $e');
          // 刪除無法解析的數據
          await _firestore.collection(_collection).doc(doc.id).delete();
        }
      }
      
      return items;
    } catch (e) {
      print('Error getting itinerary items: $e');
      return [];
    }
  }

  @override
  Future<ItineraryItemModel> getItineraryItemById(String id) async {
    final doc = await _firestore.collection(_collection).doc(id).get();
    if (!doc.exists) {
      throw Exception('Itinerary item not found');
    }
    final data = doc.data()!;
    data['id'] = doc.id;
    return ItineraryItemModel.fromJson(data);
  }

  @override
  Future<void> addItineraryItem(ItineraryItemModel item) async {
    try {
      final json = item.toJson();
      print('Adding itinerary item with data: $json');
      await _firestore.collection(_collection).doc(item.id).set(json);
      print('Itinerary item added successfully');
    } catch (e) {
      print('Error in addItineraryItem: $e');
      rethrow;
    }
  }

  @override
  Future<void> updateItineraryItem(ItineraryItemModel item) async {
    await _firestore.collection(_collection).doc(item.id).update(item.toJson());
  }

  @override
  Future<void> deleteItineraryItem(String id) async {
    await _firestore.collection(_collection).doc(id).delete();
  }

  @override
  Stream<List<ItineraryItemModel>> watchItineraryItems() {
    return _firestore.collection(_collection).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return ItineraryItemModel.fromJson(data);
      }).toList();
    });
  }
}
