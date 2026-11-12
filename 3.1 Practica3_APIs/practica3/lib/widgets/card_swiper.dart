import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/models/models.dart';

class CardSwiper extends StatelessWidget {

  final List<Breed> breeds;

  const CardSwiper({super.key, required this.breeds});
  

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    if(breeds.isEmpty){
      return Container(
        width: double.infinity,
        height: size.height * 0.5,
        child: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Container( 
        width: double.infinity,
        // Aquest multiplicador estableix el tant per cent de pantalla ocupada 50%
        height: size.height * 0.5,
        // color: Colors.red,
        child: Swiper(
          itemCount: breeds.length,
          layout: SwiperLayout.STACK,
          itemWidth: size.width * 0.75,
          itemHeight: size.height * 0.3,
          itemBuilder: (BuildContext context, int index) {
            final breed = breeds[index];
            // print(breed.name);
            return GestureDetector(
              onTap: () => Navigator.pushNamed(context, 'details', arguments: breed),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: FadeInImage(
                    placeholder: AssetImage('assets/no-image.jpg'),
                    image: NetworkImage(breed.fullImageUrl),
                    fit: BoxFit.cover),
              ),
            );
          },
        ));
  } 
}
