// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$workoutRepositoryHash() => r'980e6d6e34fcb603b5964b09bd52068ce569bd9d';

/// See also [workoutRepository].
@ProviderFor(workoutRepository)
final workoutRepositoryProvider =
    AutoDisposeProvider<WorkoutRepository>.internal(
      workoutRepository,
      name: r'workoutRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$workoutRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef WorkoutRepositoryRef = AutoDisposeProviderRef<WorkoutRepository>;
String _$workoutSessionsHash() => r'f5f0c6870a5075480d650c76261e2fae9267ed6b';

/// See also [workoutSessions].
@ProviderFor(workoutSessions)
final workoutSessionsProvider =
    AutoDisposeFutureProvider<List<WorkoutSession>>.internal(
      workoutSessions,
      name: r'workoutSessionsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$workoutSessionsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef WorkoutSessionsRef = AutoDisposeFutureProviderRef<List<WorkoutSession>>;
String _$sessionSetsHash() => r'3677b8ec0e2737909d277628e265ecfc10a22746';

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

/// See also [sessionSets].
@ProviderFor(sessionSets)
const sessionSetsProvider = SessionSetsFamily();

/// See also [sessionSets].
class SessionSetsFamily extends Family<AsyncValue<List<Map<String, dynamic>>>> {
  /// See also [sessionSets].
  const SessionSetsFamily();

  /// See also [sessionSets].
  SessionSetsProvider call(int sessionId) {
    return SessionSetsProvider(sessionId);
  }

  @override
  SessionSetsProvider getProviderOverride(
    covariant SessionSetsProvider provider,
  ) {
    return call(provider.sessionId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'sessionSetsProvider';
}

/// See also [sessionSets].
class SessionSetsProvider
    extends AutoDisposeFutureProvider<List<Map<String, dynamic>>> {
  /// See also [sessionSets].
  SessionSetsProvider(int sessionId)
    : this._internal(
        (ref) => sessionSets(ref as SessionSetsRef, sessionId),
        from: sessionSetsProvider,
        name: r'sessionSetsProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$sessionSetsHash,
        dependencies: SessionSetsFamily._dependencies,
        allTransitiveDependencies: SessionSetsFamily._allTransitiveDependencies,
        sessionId: sessionId,
      );

  SessionSetsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.sessionId,
  }) : super.internal();

  final int sessionId;

  @override
  Override overrideWith(
    FutureOr<List<Map<String, dynamic>>> Function(SessionSetsRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: SessionSetsProvider._internal(
        (ref) => create(ref as SessionSetsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        sessionId: sessionId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Map<String, dynamic>>> createElement() {
    return _SessionSetsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SessionSetsProvider && other.sessionId == sessionId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, sessionId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin SessionSetsRef
    on AutoDisposeFutureProviderRef<List<Map<String, dynamic>>> {
  /// The parameter `sessionId` of this provider.
  int get sessionId;
}

class _SessionSetsProviderElement
    extends AutoDisposeFutureProviderElement<List<Map<String, dynamic>>>
    with SessionSetsRef {
  _SessionSetsProviderElement(super.provider);

  @override
  int get sessionId => (origin as SessionSetsProvider).sessionId;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
