import 'package:flutter/material.dart';

import 'shoe.dart';

class Cart extends ChangeNotifier {

  List<Shoe> shoeShop = [

    Shoe(
      name: 'Zoom FREAK',
      price: '236',
      imagePath: 'lib/images/img4.png',
      description: 'The forward-thinking design of his latest signature shoe.',
    ),

    Shoe(
      name: 'Air jordans',
      price: '220',
      imagePath: 'lib/images/img2.png',
      description: 'Nike shoes offer stylish design, comfort, and lightweight performance for everyday wear and sports.',
    ),

    Shoe(
      name: 'Treys 6',
      price: '440',
      imagePath: 'lib/images/img4.png',
      description: 'Nike shoes offer stylish design, comfort, and lightweight performance for everyday wear and sports.',
    ),
 Shoe(
      name: 'Nike Shoe',
      price: '440',
      imagePath: 'lib/images/img2.png',
      description: 'Nike shoes offer stylish design, comfort, and lightweight performance for everyday wear and sports.',
    ),



  ];


  List<Shoe> userCart = [];


  List<Shoe> getShoeList(){
    return shoeShop;
  }


  List<Shoe> getUserCart(){
    return userCart;
  }
  void addItemToCart (Shoe shoe){
    userCart.add(shoe);
    notifyListeners();
  }
    void removeItemFromCart (Shoe shoe){
    userCart.remove(shoe);
    notifyListeners();
}
}