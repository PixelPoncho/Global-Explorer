// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Photo _$PhotoFromJson(Map<String, dynamic> json) => Photo(
      id: json['id'] as String,
      url: json['url'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String,
      description: json['description'] as String?,
      width: (json['width'] as num).toInt(),
      height: (json['height'] as num).toInt(),
      photographerName: json['photographerName'] as String,
      photographerUrl: json['photographerUrl'] as String?,
      photographerProfileImage: json['photographerProfileImage'] as String?,
      likes: (json['likes'] as num).toInt(),
      color: json['color'] as String?,
    );

Map<String, dynamic> _$PhotoToJson(Photo instance) => <String, dynamic>{
      'id': instance.id,
      'url': instance.url,
      'thumbnailUrl': instance.thumbnailUrl,
      'description': instance.description,
      'width': instance.width,
      'height': instance.height,
      'photographerName': instance.photographerName,
      'photographerUrl': instance.photographerUrl,
      'photographerProfileImage': instance.photographerProfileImage,
      'likes': instance.likes,
      'color': instance.color,
    };
