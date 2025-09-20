class Category {
  final String name;
  final String image;

  Category({required this.name, required this.image});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      name: json['title'] ?? 'No Name',
      image: (json['thumbnail'] ?? 'https://via.placeholder.com/150'),
    );
  }
}
