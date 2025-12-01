class ProductModel {
  List<Product> products;

  ProductModel({
    required this.products,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    products: List<Product>.from(json["products"].map((x) => Product.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "products": List<dynamic>.from(products.map((x) => x.toJson())),
  };
}

class Product {
  String name;
  String description;
  String nutritions;
  int rating;
  String quantity;
  List<String> images;

  Product({
    required this.name,
    required this.description,
    required this.nutritions,
    required this.rating,
    required this.quantity,
    required this.images,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    name: json["name"] ?? "",
    description: json["description"] ?? "",
    nutritions: json["nutritions"] ?? "",
    rating: json["rating"] ?? null,
    quantity: json["quantity"] ?? "",
    images: List<String>.from(json["images"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "description": description,
    "nutritions": nutritions,
    "rating": rating,
    "quantity": quantity,
    "images": List<dynamic>.from(images.map((x) => x)),
  };
}
