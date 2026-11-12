import 'package:flutter/material.dart';
import 'package:movies_app/models/models.dart'; // Asegúrate de importar tus modelos

class BreedSlider extends StatelessWidget {
  final List<Breed> breeds;
  final String? title;

  const BreedSlider({super.key, required this.breeds, this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 270,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Renderizado condicional del título
          if (title != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                title!,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)
              ),
            ),
          const SizedBox(height: 5),
          Expanded(
            child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: breeds.length,
                itemBuilder: (_, int index) => _BreedPoster(breed: breeds[index])),
          )
        ],
      ),
    );
  }
}

class _BreedPoster extends StatelessWidget {
  final Breed breed;

  const _BreedPoster({required this.breed});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      height: 190,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, 'details', arguments: breed),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: FadeInImage(
                placeholder: const AssetImage('assets/no-image.jpg'),
                image: NetworkImage(breed.fullImageUrl),
                width: 200,
                height: 150,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            breed.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          )
        ],
      ),
    );
  }
}