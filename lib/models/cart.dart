import 'package:flutter/material.dart';
import 'package:shoes_stop/models/shoe.dart';

class Cart extends ChangeNotifier{
  List<Shoe> shoeShop = [
    Shoe(name: 'Blue Rose',
         price: '\$380',
         imagePath: 'lib/images/img.png',
        description: 'Blue Roses attract Love!'
    ),
    Shoe(name: 'Enchanted Bows',
        price: '\$450',
        imagePath: 'lib/images/img_2.png',
        description: 'Mythic Lucky Bows for you..'
    ),
    Shoe(name: 'Pearl Fairy',
        price: '\$490',
        imagePath: 'lib/images/img_1.png',
        description: 'For who love Elegance'
    ),
    Shoe(name: 'Butterfly Fairy',
        price: '\$300',
        imagePath: 'lib/images/img_4.jpg',
        description: 'Mariposa at your service!'
    ),
  ];
  List<Shoe> userCart = [];

  List<Shoe> getShoeList(){
    return shoeShop;
  }

  List<Shoe> getUserCart(){
    return userCart;
  }

  void addItemToCart(Shoe shoe){
    userCart.add(shoe);
    notifyListeners();
  }

  void removeItemFromCart(Shoe shoe){
    userCart.remove(shoe);
    notifyListeners();
  }

}