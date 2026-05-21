// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exercise_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$exerciseRepositoryHash() =>
    r'4fb35bcc277d055e6d34104c83a156150223670d';

/// See also [exerciseRepository].
@ProviderFor(exerciseRepository)
final exerciseRepositoryProvider =
    AutoDisposeProvider<ExerciseRepository>.internal(
      exerciseRepository,
      name: r'exerciseRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$exerciseRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ExerciseRepositoryRef = AutoDisposeProviderRef<ExerciseRepository>;
String _$allExercisesHash() => r'29a0b8afcad25f112c819d1b0ebd6b3f1fe3ef3a';

/// See also [allExercises].
@ProviderFor(allExercises)
final allExercisesProvider = AutoDisposeFutureProvider<List<Exercise>>.internal(
  allExercises,
  name: r'allExercisesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$allExercisesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllExercisesRef = AutoDisposeFutureProviderRef<List<Exercise>>;
String _$bodyPartsHash() => r'67389cafa68b6de8089b47140442d0bb7e2fbe0a';

/// See also [bodyParts].
@ProviderFor(bodyParts)
final bodyPartsProvider =
    AutoDisposeFutureProvider<List<Map<String, String>>>.internal(
      bodyParts,
      name: r'bodyPartsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$bodyPartsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef BodyPartsRef = AutoDisposeFutureProviderRef<List<Map<String, String>>>;
String _$targetMusclesHash() => r'0d0cbbc865a58399ebc962b4d8a761521dc421fe';

/// See also [targetMuscles].
@ProviderFor(targetMuscles)
final targetMusclesProvider =
    AutoDisposeFutureProvider<List<Map<String, String>>>.internal(
      targetMuscles,
      name: r'targetMusclesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$targetMusclesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TargetMusclesRef =
    AutoDisposeFutureProviderRef<List<Map<String, String>>>;
String _$equipmentsHash() => r'57fdff75cf8de4d43cc223e97ace2337b7c01124';

/// See also [equipments].
@ProviderFor(equipments)
final equipmentsProvider =
    AutoDisposeFutureProvider<List<Map<String, String>>>.internal(
      equipments,
      name: r'equipmentsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$equipmentsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef EquipmentsRef = AutoDisposeFutureProviderRef<List<Map<String, String>>>;
String _$exerciseTypesHash() => r'd8137f6556ad560077ad94ebc440e5638faf640a';

/// See also [exerciseTypes].
@ProviderFor(exerciseTypes)
final exerciseTypesProvider =
    AutoDisposeFutureProvider<List<Map<String, String>>>.internal(
      exerciseTypes,
      name: r'exerciseTypesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$exerciseTypesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ExerciseTypesRef =
    AutoDisposeFutureProviderRef<List<Map<String, String>>>;
String _$exercisesByBodyPartHash() =>
    r'cf10508d6566951a2b95677495d86cd7d9c17f20';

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

/// See also [exercisesByBodyPart].
@ProviderFor(exercisesByBodyPart)
const exercisesByBodyPartProvider = ExercisesByBodyPartFamily();

/// See also [exercisesByBodyPart].
class ExercisesByBodyPartFamily extends Family<AsyncValue<List<Exercise>>> {
  /// See also [exercisesByBodyPart].
  const ExercisesByBodyPartFamily();

  /// See also [exercisesByBodyPart].
  ExercisesByBodyPartProvider call(String bodyPart) {
    return ExercisesByBodyPartProvider(bodyPart);
  }

  @override
  ExercisesByBodyPartProvider getProviderOverride(
    covariant ExercisesByBodyPartProvider provider,
  ) {
    return call(provider.bodyPart);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'exercisesByBodyPartProvider';
}

/// See also [exercisesByBodyPart].
class ExercisesByBodyPartProvider
    extends AutoDisposeFutureProvider<List<Exercise>> {
  /// See also [exercisesByBodyPart].
  ExercisesByBodyPartProvider(String bodyPart)
    : this._internal(
        (ref) => exercisesByBodyPart(ref as ExercisesByBodyPartRef, bodyPart),
        from: exercisesByBodyPartProvider,
        name: r'exercisesByBodyPartProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$exercisesByBodyPartHash,
        dependencies: ExercisesByBodyPartFamily._dependencies,
        allTransitiveDependencies:
            ExercisesByBodyPartFamily._allTransitiveDependencies,
        bodyPart: bodyPart,
      );

  ExercisesByBodyPartProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.bodyPart,
  }) : super.internal();

  final String bodyPart;

  @override
  Override overrideWith(
    FutureOr<List<Exercise>> Function(ExercisesByBodyPartRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ExercisesByBodyPartProvider._internal(
        (ref) => create(ref as ExercisesByBodyPartRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        bodyPart: bodyPart,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Exercise>> createElement() {
    return _ExercisesByBodyPartProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ExercisesByBodyPartProvider && other.bodyPart == bodyPart;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, bodyPart.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ExercisesByBodyPartRef on AutoDisposeFutureProviderRef<List<Exercise>> {
  /// The parameter `bodyPart` of this provider.
  String get bodyPart;
}

class _ExercisesByBodyPartProviderElement
    extends AutoDisposeFutureProviderElement<List<Exercise>>
    with ExercisesByBodyPartRef {
  _ExercisesByBodyPartProviderElement(super.provider);

  @override
  String get bodyPart => (origin as ExercisesByBodyPartProvider).bodyPart;
}

String _$exercisesByTargetMuscleHash() =>
    r'c39c8fe09dabebf0928d59335b5ecaa88cd6774f';

/// See also [exercisesByTargetMuscle].
@ProviderFor(exercisesByTargetMuscle)
const exercisesByTargetMuscleProvider = ExercisesByTargetMuscleFamily();

/// See also [exercisesByTargetMuscle].
class ExercisesByTargetMuscleFamily extends Family<AsyncValue<List<Exercise>>> {
  /// See also [exercisesByTargetMuscle].
  const ExercisesByTargetMuscleFamily();

  /// See also [exercisesByTargetMuscle].
  ExercisesByTargetMuscleProvider call(String muscle) {
    return ExercisesByTargetMuscleProvider(muscle);
  }

  @override
  ExercisesByTargetMuscleProvider getProviderOverride(
    covariant ExercisesByTargetMuscleProvider provider,
  ) {
    return call(provider.muscle);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'exercisesByTargetMuscleProvider';
}

/// See also [exercisesByTargetMuscle].
class ExercisesByTargetMuscleProvider
    extends AutoDisposeFutureProvider<List<Exercise>> {
  /// See also [exercisesByTargetMuscle].
  ExercisesByTargetMuscleProvider(String muscle)
    : this._internal(
        (ref) =>
            exercisesByTargetMuscle(ref as ExercisesByTargetMuscleRef, muscle),
        from: exercisesByTargetMuscleProvider,
        name: r'exercisesByTargetMuscleProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$exercisesByTargetMuscleHash,
        dependencies: ExercisesByTargetMuscleFamily._dependencies,
        allTransitiveDependencies:
            ExercisesByTargetMuscleFamily._allTransitiveDependencies,
        muscle: muscle,
      );

  ExercisesByTargetMuscleProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.muscle,
  }) : super.internal();

  final String muscle;

  @override
  Override overrideWith(
    FutureOr<List<Exercise>> Function(ExercisesByTargetMuscleRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ExercisesByTargetMuscleProvider._internal(
        (ref) => create(ref as ExercisesByTargetMuscleRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        muscle: muscle,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Exercise>> createElement() {
    return _ExercisesByTargetMuscleProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ExercisesByTargetMuscleProvider && other.muscle == muscle;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, muscle.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ExercisesByTargetMuscleRef
    on AutoDisposeFutureProviderRef<List<Exercise>> {
  /// The parameter `muscle` of this provider.
  String get muscle;
}

class _ExercisesByTargetMuscleProviderElement
    extends AutoDisposeFutureProviderElement<List<Exercise>>
    with ExercisesByTargetMuscleRef {
  _ExercisesByTargetMuscleProviderElement(super.provider);

  @override
  String get muscle => (origin as ExercisesByTargetMuscleProvider).muscle;
}

String _$exercisesByEquipmentHash() =>
    r'cb9192b922a3b984b9be64163a4fc9cc6477c472';

/// See also [exercisesByEquipment].
@ProviderFor(exercisesByEquipment)
const exercisesByEquipmentProvider = ExercisesByEquipmentFamily();

/// See also [exercisesByEquipment].
class ExercisesByEquipmentFamily extends Family<AsyncValue<List<Exercise>>> {
  /// See also [exercisesByEquipment].
  const ExercisesByEquipmentFamily();

  /// See also [exercisesByEquipment].
  ExercisesByEquipmentProvider call(String equipment) {
    return ExercisesByEquipmentProvider(equipment);
  }

  @override
  ExercisesByEquipmentProvider getProviderOverride(
    covariant ExercisesByEquipmentProvider provider,
  ) {
    return call(provider.equipment);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'exercisesByEquipmentProvider';
}

/// See also [exercisesByEquipment].
class ExercisesByEquipmentProvider
    extends AutoDisposeFutureProvider<List<Exercise>> {
  /// See also [exercisesByEquipment].
  ExercisesByEquipmentProvider(String equipment)
    : this._internal(
        (ref) =>
            exercisesByEquipment(ref as ExercisesByEquipmentRef, equipment),
        from: exercisesByEquipmentProvider,
        name: r'exercisesByEquipmentProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$exercisesByEquipmentHash,
        dependencies: ExercisesByEquipmentFamily._dependencies,
        allTransitiveDependencies:
            ExercisesByEquipmentFamily._allTransitiveDependencies,
        equipment: equipment,
      );

  ExercisesByEquipmentProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.equipment,
  }) : super.internal();

  final String equipment;

  @override
  Override overrideWith(
    FutureOr<List<Exercise>> Function(ExercisesByEquipmentRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ExercisesByEquipmentProvider._internal(
        (ref) => create(ref as ExercisesByEquipmentRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        equipment: equipment,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Exercise>> createElement() {
    return _ExercisesByEquipmentProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ExercisesByEquipmentProvider &&
        other.equipment == equipment;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, equipment.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ExercisesByEquipmentRef on AutoDisposeFutureProviderRef<List<Exercise>> {
  /// The parameter `equipment` of this provider.
  String get equipment;
}

class _ExercisesByEquipmentProviderElement
    extends AutoDisposeFutureProviderElement<List<Exercise>>
    with ExercisesByEquipmentRef {
  _ExercisesByEquipmentProviderElement(super.provider);

  @override
  String get equipment => (origin as ExercisesByEquipmentProvider).equipment;
}

String _$exercisesByTypeHash() => r'f35f6985103c0f9a57badd2e8cd33a0e8351a2a9';

/// See also [exercisesByType].
@ProviderFor(exercisesByType)
const exercisesByTypeProvider = ExercisesByTypeFamily();

/// See also [exercisesByType].
class ExercisesByTypeFamily extends Family<AsyncValue<List<Exercise>>> {
  /// See also [exercisesByType].
  const ExercisesByTypeFamily();

  /// See also [exercisesByType].
  ExercisesByTypeProvider call(String type) {
    return ExercisesByTypeProvider(type);
  }

  @override
  ExercisesByTypeProvider getProviderOverride(
    covariant ExercisesByTypeProvider provider,
  ) {
    return call(provider.type);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'exercisesByTypeProvider';
}

/// See also [exercisesByType].
class ExercisesByTypeProvider
    extends AutoDisposeFutureProvider<List<Exercise>> {
  /// See also [exercisesByType].
  ExercisesByTypeProvider(String type)
    : this._internal(
        (ref) => exercisesByType(ref as ExercisesByTypeRef, type),
        from: exercisesByTypeProvider,
        name: r'exercisesByTypeProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$exercisesByTypeHash,
        dependencies: ExercisesByTypeFamily._dependencies,
        allTransitiveDependencies:
            ExercisesByTypeFamily._allTransitiveDependencies,
        type: type,
      );

  ExercisesByTypeProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.type,
  }) : super.internal();

  final String type;

  @override
  Override overrideWith(
    FutureOr<List<Exercise>> Function(ExercisesByTypeRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ExercisesByTypeProvider._internal(
        (ref) => create(ref as ExercisesByTypeRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        type: type,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Exercise>> createElement() {
    return _ExercisesByTypeProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ExercisesByTypeProvider && other.type == type;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, type.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ExercisesByTypeRef on AutoDisposeFutureProviderRef<List<Exercise>> {
  /// The parameter `type` of this provider.
  String get type;
}

class _ExercisesByTypeProviderElement
    extends AutoDisposeFutureProviderElement<List<Exercise>>
    with ExercisesByTypeRef {
  _ExercisesByTypeProviderElement(super.provider);

  @override
  String get type => (origin as ExercisesByTypeProvider).type;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
