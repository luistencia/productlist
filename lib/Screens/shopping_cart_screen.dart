import 'package:flutter/material.dart';

class ShoppingCartScreen extends StatefulWidget {
  const ShoppingCartScreen({super.key});

  @override
  State<ShoppingCartScreen> createState() => _ShoppingCart();
}

class _ShoppingCart extends State<ShoppingCartScreen> {
  @override
  Widget build(BuildContext context) {

    final List<String> product = [
      'Mobile',
      'Laptop',
      'Headphones',
      'Tv',
      'Keyboard',
      'Car',
      'Bus',
      'Desktop',
      'Air Conditioner',
    ];

    final List<String>  cartItems = [];

    void addToCart(String product) {
      setState(() {
        cartItems.add(product);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$product add to card'),
          duration: const Duration(seconds: 2),
        ),
      );
    }

    void removerFromCart(String goods) {
      setState((){
      cartItems.remove(goods);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$product removed from cart'),
        duration: const Duration(seconds: 2),
      ),
    );
   }
    return  Scaffold(
      appBar: AppBar(
        title: Text(
          'Cart (${cartItems.length})'
        ),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(10),
            child:  Text(
              'Products',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: product.length,
              itemBuilder: (context, index){
                return ListTile(
                  title: Text(product[index]),
                  trailing: ElevatedButton(
                    onPressed: () =>
                    addToCart(product[index]),
                  child: const Text('Add'),
                ),
              );
            },
          ),
        ),

        const Divider(),

        const Padding(
          padding: EdgeInsets.all(10),
         child: Text(
          'Cart Item',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
       ),

       Expanded(
        child: ListView.builder(
         itemCount: cartItems.length,
         itemBuilder: (context, index) {
          return ListTile(
            title: Text(cartItems[index]),
            trailing: IconButton(
              icon: const Icon(
                Icons.delete,
                color: Colors.red,
                ),
                onPressed: () =>
                   removerFromCart(cartItems[index]),
            ),
          );
        },
      ),
    ),
  ],
 ),
);
  }
}