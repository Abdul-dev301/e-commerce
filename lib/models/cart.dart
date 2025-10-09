import 'package:flutter/widgets.dart';
import 'package:masterclass_app/models/shoe.dart';

class Cart extends ChangeNotifier {
  // list of shoe for sale

  List<Shoe> shoeShop = [
    Shoe(
      name: 'Zoom FREAK',
      price: '236',
      imagePath: 'lib/images/cool.png',
      description: 'The forwar-thinking design of his latest signature',
    ),

    Shoe(
      name: 'Sneaker',
      price: '456',
      imagePath: 'lib/images/Sneaker.png',
      description: 'ultimate sneaker ',
    ),
    Shoe(
      name: 'Air-jodan',
      price: '300',
      imagePath: 'lib/images/AirJodan.png',
      description: 'speed jodan',
    ),

    Shoe(
      name: 'Cool man',
      price: '248',
      imagePath: 'lib/images/blue.png',
      description: 'secure wildfoot',
    ),
  ];
  // list of items in user cart
  List<Shoe> userCart = [];
  // get list of shoes for sale
  List<Shoe> getShoeList() {
    return shoeShop;
  }

  // get cart
  List<Shoe> getUserCart() {
    return userCart;
  }

  // Add items to cart
  void additemToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  // Remove item from cart

  void removeItemFromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}
