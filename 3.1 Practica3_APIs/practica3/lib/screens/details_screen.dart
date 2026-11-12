import 'package:flutter/material.dart';
import 'package:movies_app/models/models.dart';
import 'package:movies_app/widgets/widgets.dart';

class DetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Breed raza = ModalRoute.of(context)?.settings.arguments as Breed;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _CustomAppBar(breed: raza),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                _PosterAndTitile(breed: raza),
                _Overview(breed: raza),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CustomAppBar extends StatelessWidget {
  final Breed breed;

  const _CustomAppBar({required this.breed});

  @override
  Widget build(BuildContext context) {
    // Exactament igual que la AppBaer però amb bon comportament davant scroll
    return SliverAppBar(
      backgroundColor: Colors.indigo,
      expandedHeight: 200,
      floating: false,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        titlePadding: EdgeInsets.all(0),
        title: Container(
          width: double.infinity,
          alignment: Alignment.bottomCenter,
          color: Colors.black45,
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(
            breed.name,
            style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
          
          ),
        ),
        background: FadeInImage(
          placeholder: AssetImage('assets/loading.gif'),
          image: NetworkImage(breed.fullImageUrl),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class _PosterAndTitile extends StatelessWidget {
  final Breed breed;

  const _PosterAndTitile({required this.breed});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: FadeInImage(
              placeholder: const AssetImage('assets/loading.gif'),
              image: NetworkImage(breed.fullImageUrl), // Imagen del póster real
              height: 150,
              width: 150, // Definir width previene saltos en el layout al cargar
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 20),
          // Expanded evita que los textos largos provoquen un error de RenderFlex en la fila
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, // Alineación a la izquierda
              children: [
                Text(
                  breed.name, // Nombre de la raza
                  style: textTheme.headlineSmall,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                ),
                Text(
                  breed.breedGroup ?? 'No group specified', // Grupo de la raza
                  style: textTheme.titleMedium,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                Text(
                  breed.origin ?? 'No origin specified', // Origen de la raza
                  style: TextStyle(color: Colors.deepOrangeAccent, fontWeight: FontWeight.w500),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                const SizedBox(height: 20),
                Text(
                  breed.lifeSpan ?? 'No life Span specified', // Grupo de la raza
                  style: textTheme.titleMedium,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                const SizedBox(height: 5),
                // el peso y altura los tuve que poner asi porque no entraba bien en la pantalla y se cortaba el texto.
                Text(
                  'Peso (kg) / Altura (cm)', // Grupo de la raza
                  style: TextStyle(color: Colors.deepOrangeAccent, fontWeight: FontWeight.bold, fontSize: 18),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                Text(
                  '[' + (breed.weight.metric) + ']', // Grupo de la raza
                  style: textTheme.titleSmall,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                Text(
                  '[' + (breed.height.metric) + ']', // Grupo de la raza
                  style: textTheme.titleSmall,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _Overview extends StatelessWidget {
  final Breed breed;

  const _Overview({required this.breed});
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            breed.description, // Descripción de la raza
            textAlign: TextAlign.justify,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 20),
          Text(
            'History', // Historia de la raza
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.orange),
          ),
          Text(
            breed.history ?? 'No history specified', // Historia de la raza
            textAlign: TextAlign.justify,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
    );
  }
}