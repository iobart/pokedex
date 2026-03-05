// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$pokemonRepositoryHash() => r'a578b65d2b7f217aa22c50bb5c3601018fa04849';

/// Provider for the repository so tests can override it.
///
/// Copied from [pokemonRepository].
@ProviderFor(pokemonRepository)
final pokemonRepositoryProvider =
    AutoDisposeProvider<PokemonRepository>.internal(
      pokemonRepository,
      name: r'pokemonRepositoryProvider',
      debugGetCreateSourceHash:
          const bool.fromEnvironment('dart.vm.product')
              ? null
              : _$pokemonRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef PokemonRepositoryRef = AutoDisposeProviderRef<PokemonRepository>;
String _$pokemonListHash() => r'aa580e32c1d42f2df5700f4eb42b657256ad0a36';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [pokemonList].
@ProviderFor(pokemonList)
const pokemonListProvider = PokemonListFamily();

/// See also [pokemonList].
class PokemonListFamily extends Family<AsyncValue<List<PokemonModel>>> {
  /// See also [pokemonList].
  const PokemonListFamily();

  /// See also [pokemonList].
  PokemonListProvider call({int offset = 0, int limit = 20}) {
    return PokemonListProvider(offset: offset, limit: limit);
  }

  @override
  PokemonListProvider getProviderOverride(
    covariant PokemonListProvider provider,
  ) {
    return call(offset: provider.offset, limit: provider.limit);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'pokemonListProvider';
}

/// See also [pokemonList].
class PokemonListProvider
    extends AutoDisposeFutureProvider<List<PokemonModel>> {
  /// See also [pokemonList].
  PokemonListProvider({int offset = 0, int limit = 20})
    : this._internal(
        (ref) =>
            pokemonList(ref as PokemonListRef, offset: offset, limit: limit),
        from: pokemonListProvider,
        name: r'pokemonListProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$pokemonListHash,
        dependencies: PokemonListFamily._dependencies,
        allTransitiveDependencies: PokemonListFamily._allTransitiveDependencies,
        offset: offset,
        limit: limit,
      );

  PokemonListProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.offset,
    required this.limit,
  }) : super.internal();

  final int offset;
  final int limit;

  @override
  Override overrideWith(
    FutureOr<List<PokemonModel>> Function(PokemonListRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: PokemonListProvider._internal(
        (ref) => create(ref as PokemonListRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        offset: offset,
        limit: limit,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<PokemonModel>> createElement() {
    return _PokemonListProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PokemonListProvider &&
        other.offset == offset &&
        other.limit == limit;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, offset.hashCode);
    hash = _SystemHash.combine(hash, limit.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin PokemonListRef on AutoDisposeFutureProviderRef<List<PokemonModel>> {
  /// The parameter `offset` of this provider.
  int get offset;

  /// The parameter `limit` of this provider.
  int get limit;
}

class _PokemonListProviderElement
    extends AutoDisposeFutureProviderElement<List<PokemonModel>>
    with PokemonListRef {
  _PokemonListProviderElement(super.provider);

  @override
  int get offset => (origin as PokemonListProvider).offset;
  @override
  int get limit => (origin as PokemonListProvider).limit;
}

String _$pokemonDetailHash() => r'98d0b5836cfa9cdd7c3781f01008b021367ee835';

/// Provider for fetching pokemon detail
///
/// Copied from [pokemonDetail].
@ProviderFor(pokemonDetail)
const pokemonDetailProvider = PokemonDetailFamily();

/// Provider for fetching pokemon detail
///
/// Copied from [pokemonDetail].
class PokemonDetailFamily extends Family<AsyncValue<PokemonDetailModel>> {
  /// Provider for fetching pokemon detail
  ///
  /// Copied from [pokemonDetail].
  const PokemonDetailFamily();

  /// Provider for fetching pokemon detail
  ///
  /// Copied from [pokemonDetail].
  PokemonDetailProvider call(String nameOrId) {
    return PokemonDetailProvider(nameOrId);
  }

  @override
  PokemonDetailProvider getProviderOverride(
    covariant PokemonDetailProvider provider,
  ) {
    return call(provider.nameOrId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'pokemonDetailProvider';
}

/// Provider for fetching pokemon detail
///
/// Copied from [pokemonDetail].
class PokemonDetailProvider
    extends AutoDisposeFutureProvider<PokemonDetailModel> {
  /// Provider for fetching pokemon detail
  ///
  /// Copied from [pokemonDetail].
  PokemonDetailProvider(String nameOrId)
    : this._internal(
        (ref) => pokemonDetail(ref as PokemonDetailRef, nameOrId),
        from: pokemonDetailProvider,
        name: r'pokemonDetailProvider',
        debugGetCreateSourceHash:
            const bool.fromEnvironment('dart.vm.product')
                ? null
                : _$pokemonDetailHash,
        dependencies: PokemonDetailFamily._dependencies,
        allTransitiveDependencies:
            PokemonDetailFamily._allTransitiveDependencies,
        nameOrId: nameOrId,
      );

  PokemonDetailProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.nameOrId,
  }) : super.internal();

  final String nameOrId;

  @override
  Override overrideWith(
    FutureOr<PokemonDetailModel> Function(PokemonDetailRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: PokemonDetailProvider._internal(
        (ref) => create(ref as PokemonDetailRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        nameOrId: nameOrId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<PokemonDetailModel> createElement() {
    return _PokemonDetailProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PokemonDetailProvider && other.nameOrId == nameOrId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, nameOrId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin PokemonDetailRef on AutoDisposeFutureProviderRef<PokemonDetailModel> {
  /// The parameter `nameOrId` of this provider.
  String get nameOrId;
}

class _PokemonDetailProviderElement
    extends AutoDisposeFutureProviderElement<PokemonDetailModel>
    with PokemonDetailRef {
  _PokemonDetailProviderElement(super.provider);

  @override
  String get nameOrId => (origin as PokemonDetailProvider).nameOrId;
}

String _$pokemonListProgressiveHash() =>
    r'cf877f56ee7c72ae3678034a5fbb1af69d61d08e';

/// Provider for progressive loading of pokemon list (yields batches)
///
/// Copied from [pokemonListProgressive].
@ProviderFor(pokemonListProgressive)
const pokemonListProgressiveProvider = PokemonListProgressiveFamily();

/// Provider for progressive loading of pokemon list (yields batches)
///
/// Copied from [pokemonListProgressive].
class PokemonListProgressiveFamily
    extends Family<AsyncValue<List<PokemonModel>>> {
  /// Provider for progressive loading of pokemon list (yields batches)
  ///
  /// Copied from [pokemonListProgressive].
  const PokemonListProgressiveFamily();

  /// Provider for progressive loading of pokemon list (yields batches)
  ///
  /// Copied from [pokemonListProgressive].
  PokemonListProgressiveProvider call({
    int offset = 0,
    int limit = 20,
    int batchSize = 5,
  }) {
    return PokemonListProgressiveProvider(
      offset: offset,
      limit: limit,
      batchSize: batchSize,
    );
  }

  @override
  PokemonListProgressiveProvider getProviderOverride(
    covariant PokemonListProgressiveProvider provider,
  ) {
    return call(
      offset: provider.offset,
      limit: provider.limit,
      batchSize: provider.batchSize,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'pokemonListProgressiveProvider';
}

/// Provider for progressive loading of pokemon list (yields batches)
///
/// Copied from [pokemonListProgressive].
class PokemonListProgressiveProvider
    extends AutoDisposeStreamProvider<List<PokemonModel>> {
  /// Provider for progressive loading of pokemon list (yields batches)
  ///
  /// Copied from [pokemonListProgressive].
  PokemonListProgressiveProvider({
    int offset = 0,
    int limit = 20,
    int batchSize = 5,
  }) : this._internal(
         (ref) => pokemonListProgressive(
           ref as PokemonListProgressiveRef,
           offset: offset,
           limit: limit,
           batchSize: batchSize,
         ),
         from: pokemonListProgressiveProvider,
         name: r'pokemonListProgressiveProvider',
         debugGetCreateSourceHash:
             const bool.fromEnvironment('dart.vm.product')
                 ? null
                 : _$pokemonListProgressiveHash,
         dependencies: PokemonListProgressiveFamily._dependencies,
         allTransitiveDependencies:
             PokemonListProgressiveFamily._allTransitiveDependencies,
         offset: offset,
         limit: limit,
         batchSize: batchSize,
       );

  PokemonListProgressiveProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.offset,
    required this.limit,
    required this.batchSize,
  }) : super.internal();

  final int offset;
  final int limit;
  final int batchSize;

  @override
  Override overrideWith(
    Stream<List<PokemonModel>> Function(PokemonListProgressiveRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: PokemonListProgressiveProvider._internal(
        (ref) => create(ref as PokemonListProgressiveRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        offset: offset,
        limit: limit,
        batchSize: batchSize,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<List<PokemonModel>> createElement() {
    return _PokemonListProgressiveProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PokemonListProgressiveProvider &&
        other.offset == offset &&
        other.limit == limit &&
        other.batchSize == batchSize;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, offset.hashCode);
    hash = _SystemHash.combine(hash, limit.hashCode);
    hash = _SystemHash.combine(hash, batchSize.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin PokemonListProgressiveRef
    on AutoDisposeStreamProviderRef<List<PokemonModel>> {
  /// The parameter `offset` of this provider.
  int get offset;

  /// The parameter `limit` of this provider.
  int get limit;

  /// The parameter `batchSize` of this provider.
  int get batchSize;
}

class _PokemonListProgressiveProviderElement
    extends AutoDisposeStreamProviderElement<List<PokemonModel>>
    with PokemonListProgressiveRef {
  _PokemonListProgressiveProviderElement(super.provider);

  @override
  int get offset => (origin as PokemonListProgressiveProvider).offset;
  @override
  int get limit => (origin as PokemonListProgressiveProvider).limit;
  @override
  int get batchSize => (origin as PokemonListProgressiveProvider).batchSize;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
