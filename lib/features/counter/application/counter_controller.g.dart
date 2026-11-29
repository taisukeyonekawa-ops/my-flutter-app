// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counter_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CounterController)
final counterControllerProvider = CounterControllerProvider._();

final class CounterControllerProvider
    extends $NotifierProvider<CounterController, CounterState> {
  CounterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'counterControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$counterControllerHash();

  @$internal
  @override
  CounterController create() => CounterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CounterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CounterState>(value),
    );
  }
}

String _$counterControllerHash() => r'e93d9c67bec6af23d92848ddc99e2dd359ee33b4';

abstract class _$CounterController extends $Notifier<CounterState> {
  CounterState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CounterState, CounterState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CounterState, CounterState>,
              CounterState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
