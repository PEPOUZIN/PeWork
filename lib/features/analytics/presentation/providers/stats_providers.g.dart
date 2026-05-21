// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stats_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$exerciseVolumeHistoryHash() =>
    r'40a69455d169406aca65eaa5f807f541802f3930';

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

/// See also [exerciseVolumeHistory].
@ProviderFor(exerciseVolumeHistory)
const exerciseVolumeHistoryProvider = ExerciseVolumeHistoryFamily();

/// See also [exerciseVolumeHistory].
class ExerciseVolumeHistoryFamily
    extends Family<AsyncValue<Map<DateTime, double>>> {
  /// See also [exerciseVolumeHistory].
  const ExerciseVolumeHistoryFamily();

  /// See also [exerciseVolumeHistory].
  ExerciseVolumeHistoryProvider call(int exerciseId) {
    return ExerciseVolumeHistoryProvider(exerciseId);
  }

  @override
  ExerciseVolumeHistoryProvider getProviderOverride(
    covariant ExerciseVolumeHistoryProvider provider,
  ) {
    return call(provider.exerciseId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'exerciseVolumeHistoryProvider';
}

/// See also [exerciseVolumeHistory].
class ExerciseVolumeHistoryProvider
    extends AutoDisposeFutureProvider<Map<DateTime, double>> {
  /// See also [exerciseVolumeHistory].
  ExerciseVolumeHistoryProvider(int exerciseId)
    : this._internal(
        (ref) =>
            exerciseVolumeHistory(ref as ExerciseVolumeHistoryRef, exerciseId),
        from: exerciseVolumeHistoryProvider,
        name: r'exerciseVolumeHistoryProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$exerciseVolumeHistoryHash,
        dependencies: ExerciseVolumeHistoryFamily._dependencies,
        allTransitiveDependencies:
            ExerciseVolumeHistoryFamily._allTransitiveDependencies,
        exerciseId: exerciseId,
      );

  ExerciseVolumeHistoryProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.exerciseId,
  }) : super.internal();

  final int exerciseId;

  @override
  Override overrideWith(
    FutureOr<Map<DateTime, double>> Function(ExerciseVolumeHistoryRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ExerciseVolumeHistoryProvider._internal(
        (ref) => create(ref as ExerciseVolumeHistoryRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        exerciseId: exerciseId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Map<DateTime, double>> createElement() {
    return _ExerciseVolumeHistoryProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ExerciseVolumeHistoryProvider &&
        other.exerciseId == exerciseId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, exerciseId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ExerciseVolumeHistoryRef
    on AutoDisposeFutureProviderRef<Map<DateTime, double>> {
  /// The parameter `exerciseId` of this provider.
  int get exerciseId;
}

class _ExerciseVolumeHistoryProviderElement
    extends AutoDisposeFutureProviderElement<Map<DateTime, double>>
    with ExerciseVolumeHistoryRef {
  _ExerciseVolumeHistoryProviderElement(super.provider);

  @override
  int get exerciseId => (origin as ExerciseVolumeHistoryProvider).exerciseId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
