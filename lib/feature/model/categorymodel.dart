class Categorymodel {
  final String id;
  final String name;
  final String imagename;

  Categorymodel({
    required this.id,
    required this.name,
    required this.imagename,
  });

  static List<Categorymodel> categories = [
    Categorymodel(id: 'Sprots', name: 'Sprots', imagename: 'sports'),
    Categorymodel(id: 'movies', name: 'movies', imagename: 'movies'),
    Categorymodel(id: 'music', name: 'music', imagename: 'music'),
  ];
}
