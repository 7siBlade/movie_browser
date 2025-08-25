import 'package:flutter/material.dart';
import 'package:movie_browser_v2/ui/widgets/base_container.dart';

class FavoriteMovieCard extends StatelessWidget {
  const FavoriteMovieCard({
    super.key,
    required this.urlImageMovie,
    required this.titleMovie,
  });

  final String urlImageMovie;
  final String titleMovie;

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
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
