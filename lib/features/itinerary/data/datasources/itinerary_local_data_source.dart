import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voyage_flow/features/itinerary/data/models/itinerary_item_model.dart';

abstract class ItineraryLocalDataSource {
  Future<List<ItineraryItemModel>> getAllItineraryItems();
  Future<ItineraryItemModel> getItineraryItemById(String id);
  Future<void> addItineraryItem(ItineraryItemModel item);
  Future<void> updateItineraryItem(ItineraryItemModel item);
  Future<void> deleteItineraryItem(String id);
}

class ItineraryLocalDataSourceImpl implements ItineraryLocalDataSource {
  static const String _storageKey = 'itinerary_items';

  Future<List<ItineraryItemModel>> _loadItems() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_storageKey);
    if (jsonString == null) return [];
    
    final List<dynamic> jsonList = json.decode(jsonString);
    return jsonList.map((json) => ItineraryItemModel.fromJson(json)).toList();
  }

  Future<void> _saveItems(List<ItineraryItemModel> items) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = items.map((item) => item.toJson()).toList();
    await prefs.setString(_storageKey, json.encode(jsonList));
  }

  @override
  Future<List<ItineraryItemModel>> getAllItineraryItems() async {
    return await _loadItems();
  }

  @override
  Future<ItineraryItemModel> getItineraryItemById(String id) async {
    final items = await _loadItems();
    return items.firstWhere((item) => item.id == id);
  }

  @override
  Future<void> addItineraryItem(ItineraryItemModel item) async {
    final items = await _loadItems();
    items.add(item);
    await _saveItems(items);
  }

  @override
  Future<void> updateItineraryItem(ItineraryItemModel item) async {
    final items = await _loadItems();
    final index = items.indexWhere((i) => i.id == item.id);
    if (index != -1) {
      items[index] = item;
      await _saveItems(items);
    }
  }

  @override
  Future<void> deleteItineraryItem(String id) async {
    final items = await _loadItems();
    items.removeWhere((item) => item.id == id);
    await _saveItems(items);
  }
}
