import 'package:equatable/equatable.dart';

/// Lifecycle of any data-loading operation.
enum ViewStatus { initial, loading, loaded, error }

/// Base state class for all Cubits.
///
/// [T] is the type of the successfully loaded data.
abstract class ViewState<T> extends Equatable {
  final ViewStatus status;
  final T? data;
  final String? errorMessage;

  const ViewState({
    required this.status,
    this.data,
    this.errorMessage,
  });

  bool get isInitial  => status == ViewStatus.initial;
  bool get isLoading  => status == ViewStatus.loading;
  bool get isLoaded   => status == ViewStatus.loaded;
  bool get isError    => status == ViewStatus.error;

  ViewState<T> copyWith({
    ViewStatus? status,
    T? data,
    String? errorMessage,
  });

  @override
  List<Object?> get props => [status, data, errorMessage];
}
