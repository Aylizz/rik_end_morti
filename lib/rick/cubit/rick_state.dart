import 'package:flutter/foundation.dart';
import '../data/rick_model.dart';

@immutable
abstract class RickState {}

class RickInitial extends RickState {}

class RickLoading extends RickState {}

class RickLoaded extends RickState {
  final List<RickModel> characters;

  RickLoaded(this.characters);
}

class RickError extends RickState {
  final String message;

  RickError(this.message);
}