import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../feature/main/profile/model/drug_model.dart';
import '../../core/constants/cloud_collection_names.dart';
import '../../feature/authentication/auth/model/auth_model.dart';
import '../utils/converter/time_converter.dart';

part 'user_model.g.dart';

@JsonSerializable(explicitToJson: true)
class UserModel {
  @JsonKey(fromJson: TimeStampConverter.dateTimeFromTimestamp)
  final DateTime? createdDate;
  final String? name;
  final String? photoUrl;
  final String? email;
  final String? id;
  final String? gender;
  final int? age;
  final int? height;
  final double? weight;
  final double? amountOfWater;
  final int? numberOfSteps;
  final String? relativePhoneNumber;
  final List<DrugModel>? usedDrags;

  const UserModel({
    this.createdDate,
    this.email,
    this.name,
    this.photoUrl,
    this.id,
    this.gender,
    this.age,
    this.height,
    this.weight,
    this.amountOfWater,
    this.numberOfSteps,
    this.relativePhoneNumber,
    this.usedDrags,
  });

  factory UserModel.fromRegister(
    AuthModel model,
    String id,
    String fullname,
    String? photoUrl,
    String gender,
    int age,
    int height,
    double weight,
    double amounWater,
    int steps,
    String? relativePhone,
  ) {
    return UserModel(
      name: fullname,
      createdDate: DateTime.now(),
      email: model.email,
      id: id,
      photoUrl: photoUrl ?? '',
      gender: gender,
      age: age,
      height: height,
      weight: weight,
      amountOfWater: amounWater,
      numberOfSteps: steps,
      relativePhoneNumber: relativePhone ?? '',
      usedDrags: const [],
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
final usersRef = FirebaseFirestore.instance.collection(CloudCollectionNames.users).withConverter<UserModel>(
      fromFirestore: (snap, _) => UserModel.fromJson(snap.data()!),
      toFirestore: (user, _) => user.toJson(),
    );
