// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Post _$PostFromJson(Map<String, dynamic> json) => _Post(
  id: (json['id'] as num).toInt(),
  authorId: (json['authorId'] as num).toInt(),
  photoUrl: json['photoUrl'] as String,
  description: json['description'] as String?,
);

Map<String, dynamic> _$PostToJson(_Post instance) => <String, dynamic>{
  'id': instance.id,
  'authorId': instance.authorId,
  'photoUrl': instance.photoUrl,
  'description': instance.description,
};
