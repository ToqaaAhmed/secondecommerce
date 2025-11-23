class Carts{
  final int productId;
  final String name;
  final double price;
  final String imagePath;
  Carts({required this.imagePath,required this.name,required this.price, required this.productId, });

}

class CartModel{
  final List<Carts> carts;
  final double totalPrice;

  CartModel({required this.totalPrice,required this.carts});

  factory CartModel.fromJson(Map<String,dynamic> json){
     List<Carts> tempList= json["products"].map<Carts>((cart){
      return Carts(imagePath: cart["imagePath"], name: cart["name"], price: cart["price"], productId: cart["id"]);
    }).toList();

    return CartModel(totalPrice: json["totalPrice"], carts: tempList);
  }
}