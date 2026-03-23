import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/rick_cubit.dart';
import 'cubit/rick_state.dart';

class RickScreen extends StatelessWidget {
  const RickScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RickCubit()..fetchCharacters(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Rick Characters'),
        ),
        body: BlocBuilder<RickCubit, RickState>(
          builder: (context, state) {
            if (state is RickLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else if (state is RickLoaded) {
              return ListView.builder(
                itemCount: state.characters.length,
                itemBuilder: (context, index) {
                  final character = state.characters[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(character.image),
                    ),
                    title: Text(character.name),
                    subtitle: Text(character.status),
                  );
                },
              );
            } else if (state is RickError) {
              return Center(
                child: Text(state.message),
              );
            }

            return const Center(
              child: Text("Инициализация..."),
            );
          },
        ),
      ),
    );
  }
}