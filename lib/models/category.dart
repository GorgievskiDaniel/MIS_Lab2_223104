class Category{
  final String id;
  final String name;
  final String thumb;
  final String description;

  Category({
    required this.id,
    required this.name,
    required this.thumb,
    required this.description
  });

  factory Category.fromJson(Map<String, dynamic> data) {
    return Category(
      id: data['idCategory'],
      name: data['strCategory'],
      thumb: data['strCategoryThumb'],
      description: data['strCategoryDescription'],
    );
  }
}