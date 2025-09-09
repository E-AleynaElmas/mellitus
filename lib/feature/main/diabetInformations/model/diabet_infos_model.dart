import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../../../core/constants/cloud_collection_names.dart';

part 'diabet_infos_model.g.dart';

@JsonSerializable()
class DiabetInfosModel {
  final List details; 
  final int id;
  final String title;

  const DiabetInfosModel({
    required this.details,
    required this.title,
    required this.id,
  });

  factory DiabetInfosModel.fromJson(Map<String, dynamic> json) => _$DiabetInfosModelFromJson(json);

  Map<String, dynamic> toJson() => _$DiabetInfosModelToJson(this);
}

final diabetInfosRef =
    FirebaseFirestore.instance.collection(CloudCollectionNames.diabetInformations).withConverter<DiabetInfosModel>(
          fromFirestore: (snap, _) => DiabetInfosModel.fromJson(snap.data()!),
          toFirestore: (model, _) => model.toJson(),
        );
