import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_cart/data/product_details.dart';
import 'package:shopping_cart/model/product.dart';
import 'package:shopping_cart/provider/product_notifier.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CatalogState();
}

class _CatalogState extends State<Cart> {

  @override
  Widget build(BuildContext context) {
    var productNotifier = Provider.of<ProductNotifier>(context);
    List<Product> updatedCart = productNotifier.updateCart();
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Cart"),
        ),
        leading: IconButton(onPressed: (){
          Navigator.pushReplacementNamed(context, "/catalogue");
        }, icon: Icon(Icons.arrow_back)),
        //centerTitle: true,
        
      ),

      body: ListView.builder(

        itemCount: updatedCart.length,
        itemBuilder: (context, index) {
          //final product = PRODUCT_DETAILS[index];
          
          final product = updatedCart[index];
         

          return Card(
            child: ListTile(
             title: Text(product.name),
              subtitle: Text(product.price),
             
            ),
          );
        },
      ),
    );
  }
}