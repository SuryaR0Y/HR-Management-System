import 'package:hrmware/features/profile/domain/entities/documents.dart';
import 'package:json_annotation/json_annotation.dart';
part 'documents_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class DocumentsModel extends Documents {
  DocumentsModel({
    required super.id,
    required super.fileName,
    required super.organizationId,
    required super.documentId,
    required super.employeeId,
    required super.createdBy,
    required super.title,
    required super.description,
    required super.deletedAt,
    required super.createdAt,
    required super.updatedAt,
  });

  factory DocumentsModel.fromJson(Map<String, dynamic> json) => _$DocumentsModelFromJson(json);
}
