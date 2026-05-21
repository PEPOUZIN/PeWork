import 'dart:convert';
import 'package:flutter/services.dart';

class CategoryImageHelper {
  static Map<String, String>? _bodyParts;
  static Map<String, String>? _muscles;
  static Map<String, String>? _equipments;
  static Map<String, String>? _exerciseTypes;

  static Future<void> init() async {
    _bodyParts = await _loadJson('flutter_assets/bodyparts.json');
    _muscles = await _loadJson('flutter_assets/muscles.json');
    _equipments = await _loadJson('flutter_assets/equipments.json');
    _exerciseTypes = await _loadJson('flutter_assets/exercisetypes.json');
  }

  static Future<Map<String, String>> _loadJson(String path) async {
    try {
      final String response = await rootBundle.loadString(path);
      final Map<String, dynamic> data = json.decode(response);
      final List<dynamic> list = data['data'];
      return {for (var item in list) item['name'].toString().toUpperCase(): item['imageUrl'].toString()};
    } catch (e) {
      print('Error loading $path: $e');
      return {};
    }
  }

  static String getImageUrl(String name, String type) {
    final key = name.toUpperCase();
    switch (type) {
      case 'bodyPart':
        return _bodyParts?[key] ?? 'https://images.unsplash.com/photo-1540497077202-7c8a3999166f?q=80&w=300';
      case 'muscle':
        return _muscles?[key] ?? 'https://images.unsplash.com/photo-1540497077202-7c8a3999166f?q=80&w=300';
      case 'equipment':
        return _equipments?[key] ?? 'https://images.unsplash.com/photo-1540497077202-7c8a3999166f?q=80&w=300';
      case 'exerciseType':
        return _exerciseTypes?[key] ?? 'https://images.unsplash.com/photo-1540497077202-7c8a3999166f?q=80&w=300';
      default:
        return 'https://images.unsplash.com/photo-1540497077202-7c8a3999166f?q=80&w=300';
    }
  }
}
