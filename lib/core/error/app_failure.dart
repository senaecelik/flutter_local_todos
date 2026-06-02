

import 'package:equatable/equatable.dart';

class AppFailure extends Equatable {
  const AppFailure({required this.message});

  final String message;
  factory AppFailure.database([String? message]) => AppFailure(message: message ?? 'Database error');

  @override
  List<Object> get props => [message];
}