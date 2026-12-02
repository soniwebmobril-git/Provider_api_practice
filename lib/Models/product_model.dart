class ProductModel {
  final int id;
  final String title;
  final String description;
  final double price;
  final String thumbnail;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.thumbnail,
  });

  ProductModel.fromJson(Map<String, dynamic> json)
      : id = json["id"],
        title = json["title"],
        description = json["description"],
        price = (json['price'] as num).toDouble(),
        thumbnail = json["thumbnail"];
}
