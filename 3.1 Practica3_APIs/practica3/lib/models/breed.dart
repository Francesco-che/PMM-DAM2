import 'dart:convert';

class Breed {
    String id;
    String name;
    String speciesId;
    String? lifeSpan;
    String? temperament;
    String? origin;
    String? countryCodes;
    String? countryCode;
    String? description;
    dynamic bredFor;
    dynamic perfectFor;
    String? breedGroup;
    String? history;
    String? altNames;
    String referenceImageId;
    Measure weight;
    Measure height;
    BreedImage image;

    Breed({
        required this.id,
        required this.name,
        required this.speciesId,
        required this.lifeSpan,
        required this.temperament,
        required this.origin,
        required this.countryCodes,
        required this.countryCode,
        required this.description,
        required this.bredFor,
        required this.perfectFor,
        required this.breedGroup,
        required this.history,
        this.altNames,
        required this.referenceImageId,
        required this.weight,
        required this.height,
        required this.image,
    });

    factory Breed.fromJson(String str) => Breed.fromMap(json.decode(str));

    String get fullImageUrl => image.url;

    factory Breed.fromMap(Map<String, dynamic> json) => Breed(
        id: json["id"],
        name: json["name"],
        speciesId: json["species_id"],
        lifeSpan: json["life_span"],
        temperament: json["temperament"],
        origin: json["origin"],
        countryCodes: json["country_codes"],
        countryCode: json["country_code"],
        description: json["description"],
        bredFor: json["bred_for"],
        perfectFor: json["perfect_for"],
        breedGroup: json["breed_group"],
        history: json["history"],
        altNames: json["alt_names"],
        referenceImageId: json["reference_image_id"],
        weight: Measure.fromMap(json["weight"]),
        height: Measure.fromMap(json["height"]),
        image: BreedImage.fromMap(json["image"]),
    );

}

class Measure {
    String imperial;
    String metric;

    Measure({
        required this.imperial,
        required this.metric,
    });

    factory Measure.fromJson(String str) => Measure.fromMap(json.decode(str));


    factory Measure.fromMap(Map<String, dynamic> json) => Measure(
        imperial: json["imperial"],
        metric: json["metric"],
    );

}

class BreedImage {
    String id;
    String url;
    int width;
    int height;

    BreedImage({
        required this.id,
        required this.url,
        required this.width,
        required this.height,
    });

    factory BreedImage.fromJson(String str) => BreedImage.fromMap(json.decode(str));

    factory BreedImage.fromMap(Map<String, dynamic> json) => BreedImage(
        id: json["id"],
        url: json["url"],
        width: json["width"],
        height: json["height"],
    );

}
