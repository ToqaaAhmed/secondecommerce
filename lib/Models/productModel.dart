class Products {
  final int productId;
  final String name;
  final String description;
  final double price;
  final String imagePath;
  Products({
    required this.productId,
    required this.name,
    required this.description,
    required this.price,
    required this.imagePath,
  });
}

class ProductModel {
  final List<Products> products;
  ProductModel({required this.products});

  factory ProductModel.fromJson(List json) {
    final List<Products> tempList = json.map<Products>((prod) {
      return Products(
        productId: prod["id"],
        name: prod["name"],
        description: prod["description"],
        price: prod["price"],
        imagePath: prod["imagePath"],
      );
    }).toList();

    return ProductModel(products: tempList);
  }
}
