import 'package:flutter/material.dart';

class DetailsScrollView extends StatelessWidget {
  const DetailsScrollView({
    super.key,
    required this.urlImageMovie,
    required this.titleMovie,
    required this.overview,
    this.isFavorite = false,
    required this.onTap,
    required this.data,
  });

  final String urlImageMovie;
  final String titleMovie;
  final String data;
  final String overview;
  final bool isFavorite;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            urlImageMovie,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  titleMovie,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                onPressed: onTap,
                icon: Icon(
                  Icons.favorite,
                  color: isFavorite ? Colors.grey[400] : Colors.red,
                ),
              )
            ],
          ),
          const SizedBox(height: 8),
          Text(
            "Дата выхода: ${data}",
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Text(
            overview,
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
