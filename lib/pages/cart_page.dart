import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoes_stop/models/cart.dart';
import '../components/cart_item.dart';
import '../models/shoe.dart';

class CartPage extends StatelessWidget{
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    //return Center(child: Text('C A R T  P A G E'));
    return Consumer<Cart>(
        builder: (context, value, child) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('M Y  C A R T', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
              ),
              const SizedBox(height: 20,),
              
              Expanded(
                  child: ListView.builder(
                    itemCount: value.getUserCart().length,
                      itemBuilder: (context, index){
                Shoe individualShoe = value.getUserCart()[index];
                return CartItem(shoe: individualShoe,);
              }
              )
              )
            ],
          ),
        ) ,
    );
  }
}