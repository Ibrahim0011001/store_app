class ProductModel {
  final String id;

  final String title;
  final String description;
  final double price;
  final String imageurl;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageurl,
  });

  factory ProductModel.fromjson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: json['price'],
      imageurl: json['thumbnail'],
    );
  }
}
