import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/movie.dart';
import '../../viewmodels/movie_view_model.dart';
import 'custon_text_filed.dart';

class MovieFormDialog extends StatefulWidget {
  final Movie? movie;

  const MovieFormDialog({super.key, this.movie});

  @override
  State<MovieFormDialog> createState() => _MovieFormDialogState();
}

class _MovieFormDialogState extends State<MovieFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _titleController;
  late TextEditingController _durationController;
  late TextEditingController _plotController;
  late TextEditingController _yearController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.movie?.title ?? '');
    _plotController = TextEditingController(text: widget.movie?.plot ?? '');
    _durationController = TextEditingController(
      text: widget.movie?.duration.toString() ?? '',
    );
    _yearController = TextEditingController(
      text: widget.movie?.year.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _durationController.dispose();
    _plotController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final newMovie = Movie(
        id: widget.movie?.id,
        title: _titleController.text,
        duration: int.parse(_durationController.text),
        plot: _plotController.text,
        year: int.parse(_yearController.text),
      );

      final vm = context.read<MovieViewModel>();
      if (widget.movie == null) {
        vm.addMovie(newMovie);
      } else {
        vm.updateMovie(newMovie);
      }
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.movie == null ? 'Aggiungi film' : 'modifica film'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustonTextFiled(
                controller: _titleController,
                label: 'Titolo',
                keyboardType: TextInputType.text,
                validator: (value) => value == null || value.isEmpty
                    ? 'campo obbligatorio'
                    : null,
              ),
              CustonTextFiled(
                controller: _durationController,
                label: 'Durata (minuti)',
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value == null || int.tryParse(value) == null
                        ? 'inserisci un numero'
                        : null,
              ),
              CustonTextFiled(
                controller: _plotController,
                label: 'trama',
                keyboardType: TextInputType.text,
                validator: (value) => value == null || value.isEmpty
                    ? 'trama obbligatoria'
                    : null,
              ),
              CustonTextFiled(
                controller: _yearController,
                label: 'anno di uscita',
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value == null || int.tryParse(value) == null
                        ? 'inserisci un anno valido'
                        : null,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Anulla'),
        ),
        ElevatedButton(
          onPressed: _submitForm,
          child: const Text('Salva'),
        ),
      ],
    );
  }
}
