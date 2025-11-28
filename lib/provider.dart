import 'package:flutter/material.dart';
import 'cart_model.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang Anda'),
      ),
      body: Consumer<CartModel>(
        builder: (context, cart, child) {
          if(cart.items.isEmpty){
            return const Center(
              child: Text('Keranjang masih kosong.') ,
              );
          }
              return ListView.builder(
                itemCount: cart.items.length,
                itemBuilder: (context, index) => ListTile(
                  title: Text(cart.items[index].name),
                  trailing: IconButton(
                    onPressed: (){
                      cart.remove(cart.items[index]);
                    }, 
                    icon: Icon(Icons.delete)
                    ),
                ),
              );
          }
        
      )
    );
  }
}
