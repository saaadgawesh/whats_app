class Roommodel {
  String id;
  final String name;
  final String description;
  final String category;
  Roommodel({
    this.id = '',
    required this.name,
    required this.description,
    required this.category,
  });

  Roommodel.fromjson(Map<String, dynamic> json)
    : this(
        category: json['category'] ?? '',
        id: json['id'] ?? '',
        description: json['description'] ?? '',
        name: json['name'] ?? '',
      );

  Map<String, dynamic> tojson() => {
    'category': category,
    'id': id,
    'description': description,
    'name': name,
  };
}
