import 'package:equatable/equatable.dart';

class MaterialEntity extends Equatable {
  final String id;
  final String title;
  final String content;
  final String filePath;
  final DateTime createdAt;
  final DateTime? lastOpened;

  const MaterialEntity({
    required this.id,
    required this.title,
    required this.content,
    required this.filePath,
    required this.createdAt,
    this.lastOpened,
  });

  MaterialEntity copyWith({
    String? id,
    String? title,
    String? content,
    String? filePath,
    DateTime? createdAt,
    DateTime? lastOpened,
  }) {
    return MaterialEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      filePath: filePath ?? this.filePath,
      createdAt: createdAt ?? this.createdAt,
      lastOpened: lastOpened ?? this.lastOpened,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    content,
    filePath,
    createdAt,
    lastOpened,
  ];
}
