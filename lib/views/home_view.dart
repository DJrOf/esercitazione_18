import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/movie_view_model.dart';
import 'components/movie_form_dialog.dart';
import 'components/movie_list_widget.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  bool _hasRequestedMovies = false;

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_hasRequestedMovies) return;
      _hasRequestedMovies = true;
      context.read<MovieViewModel>().fecthMovies();
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Movie Collection APP'),
        centerTitle: true,
      ),
      body: Consumer<MovieViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (viewModel.movies.isEmpty) {
            return const Center(
              child: Text(
                'Non hai inserito alcun film',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24),
              ),
            );
          }

          return const MovieListWidget();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => const MovieFormDialog(),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
