import 'dart:math';

import 'package:demo/entity/shoppingcart.dart';
import 'package:flutter/material.dart';

class MyShoppingCart extends StatefulWidget {
  const MyShoppingCart({super.key});

  @override
  State<MyShoppingCart> createState() => _MyShoppingCartState();
}

class _MyShoppingCartState extends State<MyShoppingCart> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back),
          ),
          title: Text("Shopping Cart"),
          actions: [shoppingButton()]),
      body: Column(
        children: [
          spc.items.length > 0 ? listItemCart() : emptyCart(),
          Container(
            height: 100,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                      left: 20, right: 20, top: 10, bottom: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [Text("Sub-Total"), Text("\$${spc.getTotal()}")],
                  ),
                ),
                Expanded(
                    child: Container(
                  decoration: BoxDecoration(color: Colors.amber),
                  child: Center(
                      child: Text(
                    "Proceed to Pay",
                    style: TextStyle(
                        color: Colors.red, fontWeight: FontWeight.bold),
                  )),
                ))
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget emptyCart() {
    return Expanded(
        child: Center(
            child: Text(
      "Your cart is Empty",
      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
    )));
  }

  Widget listItemCart() {
    return Expanded(
      child: ListView(
        children: spc.items.map((e) => myItem(e)).toList(),
      ),
    );
  }

  Widget myItem(ItemInCart itemInCart) {
    return Card(
      child: ListTile(
        leading: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
              color: Colors.red, borderRadius: BorderRadius.circular(10)),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Text("Name: ${itemInCart.name}"),
                Text("Unit: ${itemInCart.unit}"),
                Text("Price: ${itemInCart.price}\$"),
              ],
            ),
            Row(
              children: [
                Row(
                  children: [
                    IconButton(
                        onPressed: () {
                          setState(() {
                            spc.addItemInCart(itemInCart, quatity: -1);
                          });
                        },
                        icon: Icon(Icons.remove)),
                    Text("${itemInCart.quantity}"),
                    IconButton(
                        onPressed: () {
                          setState(() {
                            spc.addItemInCart(itemInCart);
                          });
                        },
                        icon: Icon(Icons.add)),
                  ],
                ),
                IconButton(
                    onPressed: () {
                      setState(() {
                        spc.remove(itemInCart);
                      });
                    },
                    icon: Icon(Icons.delete, color: Colors.red))
              ],
            )
          ],
        ),
      ),
    );
  }

  Stack shoppingButton() {
    return Stack(
      children: [
        IconButton(
          onPressed: () => null,
          icon: Icon(Icons.shopping_cart),
        ),
        spc.items.length == 0 ? SizedBox.shrink() : redPoint()
      ],
    );
  }

  Positioned redPoint() {
    return Positioned(
      top: 5,
      child: Container(
        height: 10,
        width: 10,
        decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle),
      ),
    );
  }
}
