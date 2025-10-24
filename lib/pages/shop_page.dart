import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shoes_stop/models/cart.dart';

import '../components/shoe_tile.dart';
import '../models/shoe.dart';

class ShopPage extends StatefulWidget{
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {

  void addShoeToCart(Shoe shoe){
    Provider.of<Cart>(context, listen: false).addItemToCart(shoe);
    
    showDialog(context: context, builder: (context) => AlertDialog(title: Text('Added Successfully!'),
    content: Text('Check your cart'),
    backgroundColor: Colors.pink[200],));
  }

  @override
  Widget build(BuildContext context) {
    //return Center(child: Text('S H O P  P A G E'));
    return Consumer<Cart>(builder: (context, value, child) => Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12.0),
          margin: const EdgeInsets.symmetric(horizontal: 25),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8.0)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Search...', style: TextStyle(color: Colors.grey ),),
              Icon(Icons.search, color: Colors.pink.shade700,),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 25.0),
          child: Text('Discover the Magic in You!', style: TextStyle(color: Colors.pink[600]),),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text(
                'Sparkling Picks ✨',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              Text(
                'See all',
                style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue[700]),
              )
            ],
          ),
        ),
        const SizedBox(height: 10,),
        Expanded(child: Padding(
          padding: const EdgeInsets.only(left: 25.0),
          child: ListView.builder(
            itemCount: 4,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              Shoe shoe = value.getShoeList()[index];
              //Shoe shoe = Shoe(name: 'Enchanted Bow', price: '300', imagePath: 'lib/images/img_1.jpg', description: 'Mythic Lucky Bows for you..');
              return ShoeTile(
                shoe: shoe,
                onTap: () => addShoeToCart(shoe),
              );
            },
          ),
        ),
        ),
        const Padding(padding: EdgeInsets.only(top: 20, left: 25, right: 25),
          child: Divider(
            color: Colors.pink,
          ),)
      ],
    )
    );

  }
}
