import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/helpers/file_helper.dart';
import '../../../../core/helpers/storage_helper.dart';
import '../models/material_model.dart';

abstract class MaterialLocalDataSource {
  Future<String?> loadMarkdownFile(String filePath);
  Future<List<MaterialModel>> getRecentMaterials();
  Future<void> saveRecentMaterial(MaterialModel material);
  Future<void> clearRecentMaterials();
}

class MaterialLocalDataSourceImpl implements MaterialLocalDataSource {
  static const String _recentMaterialsKey = 'recent_materials';

  @override
  Future<String?> loadMarkdownFile(String filePath) async {
    return await FileHelper.readFile(filePath);
  }

  @override
  Future<List<MaterialModel>> getRecentMaterials() async {
    try {
      await StorageHelper.init();
      final jsonString = await SharedPreferences.getInstance().then(
        (prefs) => prefs.getString(_recentMaterialsKey),
      );

      if (jsonString == null) return [];

      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList
          .map((json) => MaterialModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> saveRecentMaterial(MaterialModel material) async {
    try {
      final recentMaterials = await getRecentMaterials();

      // Remove if already exists
      recentMaterials.removeWhere((m) => m.filePath == material.filePath);

      // Add to beginning
      recentMaterials.insert(0, material);

      // Keep only last 10 items
      if (recentMaterials.length > 10) {
        recentMaterials.removeRange(10, recentMaterials.length);
      }

      final jsonList = recentMaterials.map((m) => m.toJson()).toList();
      final jsonString = json.encode(jsonList);

      await StorageHelper.init();
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_recentMaterialsKey, jsonString);
    } catch (e) {
      // Handle error silently
    }
  }

  @override
  Future<void> clearRecentMaterials() async {
    try {
      await StorageHelper.init();
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_recentMaterialsKey);
    } catch (e) {
      // Handle error silently
    }
  }
}
