import 'package:flutter_application_1/entity/product.dart';

class ItemInCart {
  late String name;
  late String unit;
  late String price;
  late int quantity;
  ItemInCart(
      {required this.name,
      required this.unit,
      required this.price,
      this.quantity = 1});
}

class Shoppingcart {
  late List<ItemInCart> items;
  Shoppingcart() {
    items = [];
  }
  //thêm sản phẩm product với số lượngn quantity vào giỏ
  void add(Product product, {int quantity = 1}) {
    for (var item in items) {
      if (item.name == product.name) {
        item.quantity += quantity;
        return;
      }
    }
    var item = ItemInCart(
        name: product.name, unit: product.unit, price: product.price);
    items.add(item);
  }

  void addItemInCart(ItemInCart itemInCart, {int quatity = 1}) {
    for (var item in items) {
      if (item.name == itemInCart.name) {
        item.quantity += quatity;
        if (item.quantity == 0) {
          item.quantity = 1;
        }
        return;
      }
    }
  }

  //xóa sản phản product với số lượng quantity khỏi giỏ
  void remove(ItemInCart itemInCart) {
    items.removeWhere((element) => itemInCart.name == element.name);
  }

  //xóa toàn bộ sản phẩm trong giỏ
  void delete() {}
  double getTotal() {
    double s = 0;
    for (var item in items) {
      num itemPrice = num.parse(item.price);
      s += item.quantity * itemPrice;
    }
    return s;
  }
}

Shoppingcart shoppingcart = new Shoppingcart();

var spc = Shoppingcart();
