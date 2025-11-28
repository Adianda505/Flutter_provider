import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_flutter/provider.dart';
import 'cart_model.dart';


void main(){
  runApp(
    ChangeNotifierProvider(
      create:(context) => CartModel(),
      child: const MyApp(),
    )
  );
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Provider Demo',
      home: ProductPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Product> product = [
      Product('Mobil'), Product('Motor'), Product('Pesawat'), Product('yacth'), Product('Kapal'), Product('Helikopter')
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Produk'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right:  20.0),
            child: Consumer<CartModel>(
              builder: (context, cart, child){
                return Badge(
                  label: Text('${cart.totalItems}'),
                  isLabelVisible: cart.totalItems > 0,
                  child: IconButton(
                    icon: const Icon(Icons.shopping_cart),
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const CartPage()));
                    },
                  )
                );
              }
            ),
            )
        ],
      ),

      body: ListView.builder(
        itemCount: product.length,
        itemBuilder: (context, index){
          final Product = product[index];
          return ListTile(
            title: Text(Product.name),
            trailing: IconButton(
              icon: const Icon(Icons.add_shopping_cart),
              onPressed: (){
                Provider.of<CartModel>(context,listen:false).add(Product);
              },
              ),
          );
        },
      ),
    );
  }
}


