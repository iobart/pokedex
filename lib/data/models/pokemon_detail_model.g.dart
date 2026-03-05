// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PokemonDetailModelImpl _$$PokemonDetailModelImplFromJson(
  Map<String, dynamic> json,
) => _$PokemonDetailModelImpl(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  height: (json['height'] as num).toDouble(),
  weight: (json['weight'] as num).toDouble(),
  types:
      (json['types'] as List<dynamic>)
          .map((e) => PokemonType.fromJson(e as Map<String, dynamic>))
          .toList(),
  abilities:
      (json['abilities'] as List<dynamic>)
          .map((e) => PokemonAbility.fromJson(e as Map<String, dynamic>))
          .toList(),
  stats:
      (json['stats'] as List<dynamic>)
          .map((e) => PokemonStat.fromJson(e as Map<String, dynamic>))
          .toList(),
  weaknesses:
      (json['weaknesses'] as List<dynamic>).map((e) => e as String).toList(),
  genderRatio: (json['genderRatio'] as num).toDouble(),
  category: json['category'] as String?,
  imageUrl: json['imageUrl'] as String?,
  description: json['description'] as String?,
);

Map<String, dynamic> _$$PokemonDetailModelImplToJson(
  _$PokemonDetailModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'height': instance.height,
  'weight': instance.weight,
  'types': instance.types,
  'abilities': instance.abilities,
  'stats': instance.stats,
  'weaknesses': instance.weaknesses,
  'genderRatio': instance.genderRatio,
  'category': instance.category,
  'imageUrl': instance.imageUrl,
  'description': instance.description,
};

_$PokemonTypeImpl _$$PokemonTypeImplFromJson(Map<String, dynamic> json) =>
    _$PokemonTypeImpl(
      name: json['name'] as String,
      slot: (json['slot'] as num).toInt(),
    );

Map<String, dynamic> _$$PokemonTypeImplToJson(_$PokemonTypeImpl instance) =>
    <String, dynamic>{'name': instance.name, 'slot': instance.slot};

_$PokemonAbilityImpl _$$PokemonAbilityImplFromJson(Map<String, dynamic> json) =>
    _$PokemonAbilityImpl(
      name: json['name'] as String,
      isHidden: json['isHidden'] as bool,
      slot: (json['slot'] as num).toInt(),
    );

Map<String, dynamic> _$$PokemonAbilityImplToJson(
  _$PokemonAbilityImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'isHidden': instance.isHidden,
  'slot': instance.slot,
};

_$PokemonStatImpl _$$PokemonStatImplFromJson(Map<String, dynamic> json) =>
    _$PokemonStatImpl(
      name: json['name'] as String,
      baseStat: (json['baseStat'] as num).toInt(),
      statName: json['statName'] as String,
    );

Map<String, dynamic> _$$PokemonStatImplToJson(_$PokemonStatImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'baseStat': instance.baseStat,
      'statName': instance.statName,
    };
