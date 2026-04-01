import 'package:hrmware/features/profile/domain/entities/document_add_data.dart';
import 'package:json_annotation/json_annotation.dart';
part 'document_add_data_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class DocumentAddDataModel extends DocumentAddData {
  DocumentAddDataModel({required super.title, required super.description, required super.document});

  factory DocumentAddDataModel.fromJson(Map<String, dynamic> json) => _$DocumentAddDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$DocumentAddDataModelToJson(this);
}
