// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_detail_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PokemonDetailModel _$PokemonDetailModelFromJson(Map<String, dynamic> json) {
  return _PokemonDetailModel.fromJson(json);
}

/// @nodoc
mixin _$PokemonDetailModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get height => throw _privateConstructorUsedError;
  double get weight => throw _privateConstructorUsedError;
  List<PokemonType> get types => throw _privateConstructorUsedError;
  List<PokemonAbility> get abilities => throw _privateConstructorUsedError;
  List<PokemonStat> get stats => throw _privateConstructorUsedError;
  List<String> get weaknesses => throw _privateConstructorUsedError;
  double get genderRatio =>
      throw _privateConstructorUsedError; // 0.0 = 100% female, 1.0 = 100% male, -1 = genderless
  String? get category => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;

  /// Serializes this PokemonDetailModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonDetailModelCopyWith<PokemonDetailModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonDetailModelCopyWith<$Res> {
  factory $PokemonDetailModelCopyWith(
    PokemonDetailModel value,
    $Res Function(PokemonDetailModel) then,
  ) = _$PokemonDetailModelCopyWithImpl<$Res, PokemonDetailModel>;
  @useResult
  $Res call({
    int id,
    String name,
    double height,
    double weight,
    List<PokemonType> types,
    List<PokemonAbility> abilities,
    List<PokemonStat> stats,
    List<String> weaknesses,
    double genderRatio,
    String? category,
    String? imageUrl,
    String? description,
  });
}

/// @nodoc
class _$PokemonDetailModelCopyWithImpl<$Res, $Val extends PokemonDetailModel>
    implements $PokemonDetailModelCopyWith<$Res> {
  _$PokemonDetailModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? height = null,
    Object? weight = null,
    Object? types = null,
    Object? abilities = null,
    Object? stats = null,
    Object? weaknesses = null,
    Object? genderRatio = null,
    Object? category = freezed,
    Object? imageUrl = freezed,
    Object? description = freezed,
  }) {
    return _then(
      _value.copyWith(
            id:
                null == id
                    ? _value.id
                    : id // ignore: cast_nullable_to_non_nullable
                        as int,
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
            height:
                null == height
                    ? _value.height
                    : height // ignore: cast_nullable_to_non_nullable
                        as double,
            weight:
                null == weight
                    ? _value.weight
                    : weight // ignore: cast_nullable_to_non_nullable
                        as double,
            types:
                null == types
                    ? _value.types
                    : types // ignore: cast_nullable_to_non_nullable
                        as List<PokemonType>,
            abilities:
                null == abilities
                    ? _value.abilities
                    : abilities // ignore: cast_nullable_to_non_nullable
                        as List<PokemonAbility>,
            stats:
                null == stats
                    ? _value.stats
                    : stats // ignore: cast_nullable_to_non_nullable
                        as List<PokemonStat>,
            weaknesses:
                null == weaknesses
                    ? _value.weaknesses
                    : weaknesses // ignore: cast_nullable_to_non_nullable
                        as List<String>,
            genderRatio:
                null == genderRatio
                    ? _value.genderRatio
                    : genderRatio // ignore: cast_nullable_to_non_nullable
                        as double,
            category:
                freezed == category
                    ? _value.category
                    : category // ignore: cast_nullable_to_non_nullable
                        as String?,
            imageUrl:
                freezed == imageUrl
                    ? _value.imageUrl
                    : imageUrl // ignore: cast_nullable_to_non_nullable
                        as String?,
            description:
                freezed == description
                    ? _value.description
                    : description // ignore: cast_nullable_to_non_nullable
                        as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PokemonDetailModelImplCopyWith<$Res>
    implements $PokemonDetailModelCopyWith<$Res> {
  factory _$$PokemonDetailModelImplCopyWith(
    _$PokemonDetailModelImpl value,
    $Res Function(_$PokemonDetailModelImpl) then,
  ) = __$$PokemonDetailModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String name,
    double height,
    double weight,
    List<PokemonType> types,
    List<PokemonAbility> abilities,
    List<PokemonStat> stats,
    List<String> weaknesses,
    double genderRatio,
    String? category,
    String? imageUrl,
    String? description,
  });
}

/// @nodoc
class __$$PokemonDetailModelImplCopyWithImpl<$Res>
    extends _$PokemonDetailModelCopyWithImpl<$Res, _$PokemonDetailModelImpl>
    implements _$$PokemonDetailModelImplCopyWith<$Res> {
  __$$PokemonDetailModelImplCopyWithImpl(
    _$PokemonDetailModelImpl _value,
    $Res Function(_$PokemonDetailModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? height = null,
    Object? weight = null,
    Object? types = null,
    Object? abilities = null,
    Object? stats = null,
    Object? weaknesses = null,
    Object? genderRatio = null,
    Object? category = freezed,
    Object? imageUrl = freezed,
    Object? description = freezed,
  }) {
    return _then(
      _$PokemonDetailModelImpl(
        id:
            null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                    as int,
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
        height:
            null == height
                ? _value.height
                : height // ignore: cast_nullable_to_non_nullable
                    as double,
        weight:
            null == weight
                ? _value.weight
                : weight // ignore: cast_nullable_to_non_nullable
                    as double,
        types:
            null == types
                ? _value._types
                : types // ignore: cast_nullable_to_non_nullable
                    as List<PokemonType>,
        abilities:
            null == abilities
                ? _value._abilities
                : abilities // ignore: cast_nullable_to_non_nullable
                    as List<PokemonAbility>,
        stats:
            null == stats
                ? _value._stats
                : stats // ignore: cast_nullable_to_non_nullable
                    as List<PokemonStat>,
        weaknesses:
            null == weaknesses
                ? _value._weaknesses
                : weaknesses // ignore: cast_nullable_to_non_nullable
                    as List<String>,
        genderRatio:
            null == genderRatio
                ? _value.genderRatio
                : genderRatio // ignore: cast_nullable_to_non_nullable
                    as double,
        category:
            freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                    as String?,
        imageUrl:
            freezed == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                    as String?,
        description:
            freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                    as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonDetailModelImpl implements _PokemonDetailModel {
  const _$PokemonDetailModelImpl({
    required this.id,
    required this.name,
    required this.height,
    required this.weight,
    required final List<PokemonType> types,
    required final List<PokemonAbility> abilities,
    required final List<PokemonStat> stats,
    required final List<String> weaknesses,
    required this.genderRatio,
    this.category,
    this.imageUrl,
    this.description,
  }) : _types = types,
       _abilities = abilities,
       _stats = stats,
       _weaknesses = weaknesses;

  factory _$PokemonDetailModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonDetailModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final double height;
  @override
  final double weight;
  final List<PokemonType> _types;
  @override
  List<PokemonType> get types {
    if (_types is EqualUnmodifiableListView) return _types;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_types);
  }

  final List<PokemonAbility> _abilities;
  @override
  List<PokemonAbility> get abilities {
    if (_abilities is EqualUnmodifiableListView) return _abilities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_abilities);
  }

  final List<PokemonStat> _stats;
  @override
  List<PokemonStat> get stats {
    if (_stats is EqualUnmodifiableListView) return _stats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_stats);
  }

  final List<String> _weaknesses;
  @override
  List<String> get weaknesses {
    if (_weaknesses is EqualUnmodifiableListView) return _weaknesses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_weaknesses);
  }

  @override
  final double genderRatio;
  // 0.0 = 100% female, 1.0 = 100% male, -1 = genderless
  @override
  final String? category;
  @override
  final String? imageUrl;
  @override
  final String? description;

  @override
  String toString() {
    return 'PokemonDetailModel(id: $id, name: $name, height: $height, weight: $weight, types: $types, abilities: $abilities, stats: $stats, weaknesses: $weaknesses, genderRatio: $genderRatio, category: $category, imageUrl: $imageUrl, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonDetailModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            const DeepCollectionEquality().equals(other._types, _types) &&
            const DeepCollectionEquality().equals(
              other._abilities,
              _abilities,
            ) &&
            const DeepCollectionEquality().equals(other._stats, _stats) &&
            const DeepCollectionEquality().equals(
              other._weaknesses,
              _weaknesses,
            ) &&
            (identical(other.genderRatio, genderRatio) ||
                other.genderRatio == genderRatio) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    height,
    weight,
    const DeepCollectionEquality().hash(_types),
    const DeepCollectionEquality().hash(_abilities),
    const DeepCollectionEquality().hash(_stats),
    const DeepCollectionEquality().hash(_weaknesses),
    genderRatio,
    category,
    imageUrl,
    description,
  );

  /// Create a copy of PokemonDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonDetailModelImplCopyWith<_$PokemonDetailModelImpl> get copyWith =>
      __$$PokemonDetailModelImplCopyWithImpl<_$PokemonDetailModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonDetailModelImplToJson(this);
  }
}

abstract class _PokemonDetailModel implements PokemonDetailModel {
  const factory _PokemonDetailModel({
    required final int id,
    required final String name,
    required final double height,
    required final double weight,
    required final List<PokemonType> types,
    required final List<PokemonAbility> abilities,
    required final List<PokemonStat> stats,
    required final List<String> weaknesses,
    required final double genderRatio,
    final String? category,
    final String? imageUrl,
    final String? description,
  }) = _$PokemonDetailModelImpl;

  factory _PokemonDetailModel.fromJson(Map<String, dynamic> json) =
      _$PokemonDetailModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  double get height;
  @override
  double get weight;
  @override
  List<PokemonType> get types;
  @override
  List<PokemonAbility> get abilities;
  @override
  List<PokemonStat> get stats;
  @override
  List<String> get weaknesses;
  @override
  double get genderRatio; // 0.0 = 100% female, 1.0 = 100% male, -1 = genderless
  @override
  String? get category;
  @override
  String? get imageUrl;
  @override
  String? get description;

  /// Create a copy of PokemonDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonDetailModelImplCopyWith<_$PokemonDetailModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonType _$PokemonTypeFromJson(Map<String, dynamic> json) {
  return _PokemonType.fromJson(json);
}

/// @nodoc
mixin _$PokemonType {
  String get name => throw _privateConstructorUsedError;
  int get slot => throw _privateConstructorUsedError;

  /// Serializes this PokemonType to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonTypeCopyWith<PokemonType> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonTypeCopyWith<$Res> {
  factory $PokemonTypeCopyWith(
    PokemonType value,
    $Res Function(PokemonType) then,
  ) = _$PokemonTypeCopyWithImpl<$Res, PokemonType>;
  @useResult
  $Res call({String name, int slot});
}

/// @nodoc
class _$PokemonTypeCopyWithImpl<$Res, $Val extends PokemonType>
    implements $PokemonTypeCopyWith<$Res> {
  _$PokemonTypeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? slot = null}) {
    return _then(
      _value.copyWith(
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
            slot:
                null == slot
                    ? _value.slot
                    : slot // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PokemonTypeImplCopyWith<$Res>
    implements $PokemonTypeCopyWith<$Res> {
  factory _$$PokemonTypeImplCopyWith(
    _$PokemonTypeImpl value,
    $Res Function(_$PokemonTypeImpl) then,
  ) = __$$PokemonTypeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, int slot});
}

/// @nodoc
class __$$PokemonTypeImplCopyWithImpl<$Res>
    extends _$PokemonTypeCopyWithImpl<$Res, _$PokemonTypeImpl>
    implements _$$PokemonTypeImplCopyWith<$Res> {
  __$$PokemonTypeImplCopyWithImpl(
    _$PokemonTypeImpl _value,
    $Res Function(_$PokemonTypeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonType
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? name = null, Object? slot = null}) {
    return _then(
      _$PokemonTypeImpl(
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
        slot:
            null == slot
                ? _value.slot
                : slot // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonTypeImpl implements _PokemonType {
  const _$PokemonTypeImpl({required this.name, required this.slot});

  factory _$PokemonTypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonTypeImplFromJson(json);

  @override
  final String name;
  @override
  final int slot;

  @override
  String toString() {
    return 'PokemonType(name: $name, slot: $slot)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonTypeImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.slot, slot) || other.slot == slot));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, slot);

  /// Create a copy of PokemonType
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonTypeImplCopyWith<_$PokemonTypeImpl> get copyWith =>
      __$$PokemonTypeImplCopyWithImpl<_$PokemonTypeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonTypeImplToJson(this);
  }
}

abstract class _PokemonType implements PokemonType {
  const factory _PokemonType({
    required final String name,
    required final int slot,
  }) = _$PokemonTypeImpl;

  factory _PokemonType.fromJson(Map<String, dynamic> json) =
      _$PokemonTypeImpl.fromJson;

  @override
  String get name;
  @override
  int get slot;

  /// Create a copy of PokemonType
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonTypeImplCopyWith<_$PokemonTypeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonAbility _$PokemonAbilityFromJson(Map<String, dynamic> json) {
  return _PokemonAbility.fromJson(json);
}

/// @nodoc
mixin _$PokemonAbility {
  String get name => throw _privateConstructorUsedError;
  bool get isHidden => throw _privateConstructorUsedError;
  int get slot => throw _privateConstructorUsedError;

  /// Serializes this PokemonAbility to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonAbility
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonAbilityCopyWith<PokemonAbility> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonAbilityCopyWith<$Res> {
  factory $PokemonAbilityCopyWith(
    PokemonAbility value,
    $Res Function(PokemonAbility) then,
  ) = _$PokemonAbilityCopyWithImpl<$Res, PokemonAbility>;
  @useResult
  $Res call({String name, bool isHidden, int slot});
}

/// @nodoc
class _$PokemonAbilityCopyWithImpl<$Res, $Val extends PokemonAbility>
    implements $PokemonAbilityCopyWith<$Res> {
  _$PokemonAbilityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonAbility
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? isHidden = null,
    Object? slot = null,
  }) {
    return _then(
      _value.copyWith(
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
            isHidden:
                null == isHidden
                    ? _value.isHidden
                    : isHidden // ignore: cast_nullable_to_non_nullable
                        as bool,
            slot:
                null == slot
                    ? _value.slot
                    : slot // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PokemonAbilityImplCopyWith<$Res>
    implements $PokemonAbilityCopyWith<$Res> {
  factory _$$PokemonAbilityImplCopyWith(
    _$PokemonAbilityImpl value,
    $Res Function(_$PokemonAbilityImpl) then,
  ) = __$$PokemonAbilityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, bool isHidden, int slot});
}

/// @nodoc
class __$$PokemonAbilityImplCopyWithImpl<$Res>
    extends _$PokemonAbilityCopyWithImpl<$Res, _$PokemonAbilityImpl>
    implements _$$PokemonAbilityImplCopyWith<$Res> {
  __$$PokemonAbilityImplCopyWithImpl(
    _$PokemonAbilityImpl _value,
    $Res Function(_$PokemonAbilityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonAbility
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? isHidden = null,
    Object? slot = null,
  }) {
    return _then(
      _$PokemonAbilityImpl(
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
        isHidden:
            null == isHidden
                ? _value.isHidden
                : isHidden // ignore: cast_nullable_to_non_nullable
                    as bool,
        slot:
            null == slot
                ? _value.slot
                : slot // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonAbilityImpl implements _PokemonAbility {
  const _$PokemonAbilityImpl({
    required this.name,
    required this.isHidden,
    required this.slot,
  });

  factory _$PokemonAbilityImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonAbilityImplFromJson(json);

  @override
  final String name;
  @override
  final bool isHidden;
  @override
  final int slot;

  @override
  String toString() {
    return 'PokemonAbility(name: $name, isHidden: $isHidden, slot: $slot)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonAbilityImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.isHidden, isHidden) ||
                other.isHidden == isHidden) &&
            (identical(other.slot, slot) || other.slot == slot));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, isHidden, slot);

  /// Create a copy of PokemonAbility
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonAbilityImplCopyWith<_$PokemonAbilityImpl> get copyWith =>
      __$$PokemonAbilityImplCopyWithImpl<_$PokemonAbilityImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonAbilityImplToJson(this);
  }
}

abstract class _PokemonAbility implements PokemonAbility {
  const factory _PokemonAbility({
    required final String name,
    required final bool isHidden,
    required final int slot,
  }) = _$PokemonAbilityImpl;

  factory _PokemonAbility.fromJson(Map<String, dynamic> json) =
      _$PokemonAbilityImpl.fromJson;

  @override
  String get name;
  @override
  bool get isHidden;
  @override
  int get slot;

  /// Create a copy of PokemonAbility
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonAbilityImplCopyWith<_$PokemonAbilityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonStat _$PokemonStatFromJson(Map<String, dynamic> json) {
  return _PokemonStat.fromJson(json);
}

/// @nodoc
mixin _$PokemonStat {
  String get name => throw _privateConstructorUsedError;
  int get baseStat => throw _privateConstructorUsedError;
  String get statName => throw _privateConstructorUsedError;

  /// Serializes this PokemonStat to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonStat
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonStatCopyWith<PokemonStat> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonStatCopyWith<$Res> {
  factory $PokemonStatCopyWith(
    PokemonStat value,
    $Res Function(PokemonStat) then,
  ) = _$PokemonStatCopyWithImpl<$Res, PokemonStat>;
  @useResult
  $Res call({String name, int baseStat, String statName});
}

/// @nodoc
class _$PokemonStatCopyWithImpl<$Res, $Val extends PokemonStat>
    implements $PokemonStatCopyWith<$Res> {
  _$PokemonStatCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonStat
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? baseStat = null,
    Object? statName = null,
  }) {
    return _then(
      _value.copyWith(
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
            baseStat:
                null == baseStat
                    ? _value.baseStat
                    : baseStat // ignore: cast_nullable_to_non_nullable
                        as int,
            statName:
                null == statName
                    ? _value.statName
                    : statName // ignore: cast_nullable_to_non_nullable
                        as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PokemonStatImplCopyWith<$Res>
    implements $PokemonStatCopyWith<$Res> {
  factory _$$PokemonStatImplCopyWith(
    _$PokemonStatImpl value,
    $Res Function(_$PokemonStatImpl) then,
  ) = __$$PokemonStatImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, int baseStat, String statName});
}

/// @nodoc
class __$$PokemonStatImplCopyWithImpl<$Res>
    extends _$PokemonStatCopyWithImpl<$Res, _$PokemonStatImpl>
    implements _$$PokemonStatImplCopyWith<$Res> {
  __$$PokemonStatImplCopyWithImpl(
    _$PokemonStatImpl _value,
    $Res Function(_$PokemonStatImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonStat
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? baseStat = null,
    Object? statName = null,
  }) {
    return _then(
      _$PokemonStatImpl(
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
        baseStat:
            null == baseStat
                ? _value.baseStat
                : baseStat // ignore: cast_nullable_to_non_nullable
                    as int,
        statName:
            null == statName
                ? _value.statName
                : statName // ignore: cast_nullable_to_non_nullable
                    as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonStatImpl implements _PokemonStat {
  const _$PokemonStatImpl({
    required this.name,
    required this.baseStat,
    required this.statName,
  });

  factory _$PokemonStatImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonStatImplFromJson(json);

  @override
  final String name;
  @override
  final int baseStat;
  @override
  final String statName;

  @override
  String toString() {
    return 'PokemonStat(name: $name, baseStat: $baseStat, statName: $statName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonStatImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.baseStat, baseStat) ||
                other.baseStat == baseStat) &&
            (identical(other.statName, statName) ||
                other.statName == statName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, baseStat, statName);

  /// Create a copy of PokemonStat
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonStatImplCopyWith<_$PokemonStatImpl> get copyWith =>
      __$$PokemonStatImplCopyWithImpl<_$PokemonStatImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonStatImplToJson(this);
  }
}

abstract class _PokemonStat implements PokemonStat {
  const factory _PokemonStat({
    required final String name,
    required final int baseStat,
    required final String statName,
  }) = _$PokemonStatImpl;

  factory _PokemonStat.fromJson(Map<String, dynamic> json) =
      _$PokemonStatImpl.fromJson;

  @override
  String get name;
  @override
  int get baseStat;
  @override
  String get statName;

  /// Create a copy of PokemonStat
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonStatImplCopyWith<_$PokemonStatImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
