import 'package:flutter_bloc/flutter_bloc.dart';
import 'rick_state.dart';
import '../data/rick_model.dart';

class RickCubit extends Cubit<RickState> {
  RickCubit() : super(RickInitial());

  Future<void> fetchCharacters() async {
    emit(RickLoading());

    try {
      await Future.delayed(const Duration(seconds: 2));

      final characters = [
        RickModel(
          id: 1,
          name: "Rick Sanchez",
          status: "Alive",
          image: "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
        ),
        RickModel(
          id: 2,
          name: "Morty Smith",
          status: "Alive",
          image: "https://rickandmortyapi.com/api/character/avatar/2.jpeg",
        ),
      ];

      emit(RickLoaded(characters));
    } catch (e) {
      emit(RickError("Не удалось загрузить данные"));
    }
  }
}