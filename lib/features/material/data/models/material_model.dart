import '../../domain/entities/material_entity.dart';

class MaterialModel extends MaterialEntity {
  const MaterialModel({
    required super.id,
    required super.title,
    required super.content,
    required super.filePath,
    required super.createdAt,
    super.lastOpened,
  });

  factory MaterialModel.fromJson(Map<String, dynamic> json) {
    return MaterialModel(
      id: json['id'] as String,
      title: json['title'] as String,
      content: json['content'] as String,
      filePath: json['filePath'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastOpened: json['lastOpened'] != null
          ? DateTime.parse(json['lastOpened'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'filePath': filePath,
      'createdAt': createdAt.toIso8601String(),
      'lastOpened': lastOpened?.toIso8601String(),
    };
  }

  factory MaterialModel.fromEntity(MaterialEntity entity) {
    return MaterialModel(
      id: entity.id,
      title: entity.title,
      content: entity.content,
      filePath: entity.filePath,
      createdAt: entity.createdAt,
      lastOpened: entity.lastOpened,
    );
  }
}
