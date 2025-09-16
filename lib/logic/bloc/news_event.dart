import 'package:equatable/equatable.dart';

abstract class NewsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

/// Default fetch (general)
class FetchNews extends NewsEvent {}

/// Fetch by category
class FetchNewsByCategory extends NewsEvent {
  final String category;

  FetchNewsByCategory(this.category);

  @override
  List<Object?> get props => [category];
}
