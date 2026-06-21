import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sneakertute/components/shoe_tile.dart';
import 'package:sneakertute/models/cart.dart';
import 'package:sneakertute/models/shoe.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {


  void addShoeToCart(Shoe shoe) {

    Provider.of<Cart>(context, listen: false)
        .addItemToCart(shoe);


    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Successfully Added'),
        content: Text('Check your cart'),
      ),
    );
  }



  @override
  Widget build(BuildContext context) {

    return Consumer<Cart>(
      builder: (context, value, child) => Column(

        children: [


          Container(
            padding: EdgeInsets.all(12),
            margin: EdgeInsets.symmetric(horizontal: 25),

            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),


            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [

                Text(
                  'Search',
                  style: TextStyle(color: Colors.grey),
                ),

                Icon(
                  Icons.search,
                  color: Colors.grey,
                ),

              ],
            ),
          ),




          Padding(
            padding: const EdgeInsets.symmetric(vertical: 25),

            child: Text(

              'everyone flies.. some fly longer than others',

              style: TextStyle(
                color: Colors.grey[700],
              ),

            ),
          ),





          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),

            child: Row(

              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [


                Text(
                  'Hot Picks 🔥',

                  style: TextStyle(

                    fontWeight: FontWeight.bold,

                    fontSize: 24,

                  ),
                ),



                Text(

                  'See all',

                  style: TextStyle(

                    fontWeight: FontWeight.bold,

                    color: Colors.blue,

                  ),

                ),


              ],

            ),

          ),





          SizedBox(height: 10),




          Expanded(

            child: ListView.builder(

              itemCount: value.getShoeList().length,

              scrollDirection: Axis.horizontal,


              itemBuilder: (context, index) {


                Shoe shoe = value.getShoeList()[index];



                return ShoeTile(

                  shoe: shoe,

                  onTap: () => addShoeToCart(shoe),

                );

              },

            ),

          ),





          Divider(

            color: Colors.white,

          ),


        ],

      ),

    );

  }

}