import 'package:flutter/material.dart';
import 'package:movie_browser_v2/ui/widgets/widgets.dart';

class MoviesCard extends StatelessWidget {
  const MoviesCard({
    super.key,
    required this.urlImageMovie,
    required this.titleMovie,
    required this.shortDescriptionMovie,
    this.isFavorite = false,
    required this.onTap,
  });

  final String urlImageMovie;
  final String titleMovie;
  final String shortDescriptionMovie;
  final bool isFavorite;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BaseContainer(
      height: 150,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Image.network(urlImageMovie),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    titleMovie,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    shortDescriptionMovie,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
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
    );
  }
}
