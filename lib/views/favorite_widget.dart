import 'package:flutter/material.dart';
import '../viewmodels/favorite_viewmodel.dart';

class FavoriteWidget extends StatefulWidget {
  const FavoriteWidget({super.key});

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget> {
  final FavoriteViewModel _viewModel = FavoriteViewModel();

  void _toggleFavorite() {
    setState(() {
      _viewModel.toggleFavorite();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          icon: Icon(
            _viewModel.isFavorited ? Icons.star : Icons.star_border,
            color: Colors.red[500],
          ),
          onPressed: _toggleFavorite,
        ),
        const SizedBox(width: 4), // espacio pequeñito entre estrella y número
        Text('${_viewModel.favoriteCount}'),
      ],
    );
  }
}
