import 'package:flutter/material.dart';
import 'package:movies_app/providers/breeds_providers.dart';
import 'package:movies_app/widgets/widgets.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final breedsProvider= Provider.of<BreedsProvider>(context);

    // print(breedsProvider.initialBreeds);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Razas de perros (Breeds API)'),
        elevation: 0,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search_outlined))
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          child: Column(
            children: [
              // Targetes principals
              CardSwiper(breeds: breedsProvider.initialBreeds),

              // Slider de pel·licules
              BreedSlider(
                breeds: breedsProvider.moreBreeds,
                title: 'Mas razas',
              ),
              // Poodeu fer la prova d'afegir-ne uns quants, veureu com cada llista és independent
              // BreedSlider(),
              // MovieSlider(),
            ],
          ),
        ),
      ),
    );
  }
}
