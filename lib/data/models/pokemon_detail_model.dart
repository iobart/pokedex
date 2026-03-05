import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon_detail_model.freezed.dart';
part 'pokemon_detail_model.g.dart';

@freezed
class PokemonDetailModel with _$PokemonDetailModel {
  const factory PokemonDetailModel({
    required int id,
    required String name,
    required double height,
    required double weight,
    required List<PokemonType> types,
    required List<PokemonAbility> abilities,
    required List<PokemonStat> stats,
    required List<String> weaknesses,
    required double genderRatio, // 0.0 = 100% female, 1.0 = 100% male, -1 = genderless
    String? category,
    String? imageUrl,
    String? description,
  }) = _PokemonDetailModel;

  factory PokemonDetailModel.fromJson(Map<String, dynamic> json) => _$PokemonDetailModelFromJson(json);
}

@freezed
class PokemonType with _$PokemonType {
  const factory PokemonType({
    required String name,
    required int slot,
  }) = _PokemonType;

  factory PokemonType.fromJson(Map<String, dynamic> json) => _$PokemonTypeFromJson(json);
}

@freezed
class PokemonAbility with _$PokemonAbility {
  const factory PokemonAbility({
    required String name,
    required bool isHidden,
    required int slot,
  }) = _PokemonAbility;

  factory PokemonAbility.fromJson(Map<String, dynamic> json) => _$PokemonAbilityFromJson(json);
}

@freezed
class PokemonStat with _$PokemonStat {
  const factory PokemonStat({
    required String name,
    required int baseStat,
    required String statName,
  }) = _PokemonStat;

  factory PokemonStat.fromJson(Map<String, dynamic> json) => _$PokemonStatFromJson(json);
}
