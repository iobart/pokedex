// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PokemonModelImpl _$$PokemonModelImplFromJson(
  Map<String, dynamic> json,
) => _$PokemonModelImpl(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  imageUrl: json['imageUrl'] as String?,
  types: (json['types'] as List<dynamic>?)?.map((e) => e as String).toList(),
  typeNames:
      (json['typeNames'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$$PokemonModelImplToJson(_$PokemonModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'imageUrl': instance.imageUrl,
      'types': instance.types,
      'typeNames': instance.typeNames,
    };
