import 'package:flutter/material.dart';
import 'package:sneakertute/models/shoe.dart';

class ShoeTile extends StatelessWidget {

  final Shoe shoe;
  final void Function()? onTap;

  const ShoeTile({
    super.key,
    required this.shoe,
    this.onTap,
  });


  @override
  Widget build(BuildContext context) {

    return Container(

      margin: const EdgeInsets.only(left: 25),

      width: 280,

      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),


      child: Column(

        mainAxisAlignment: MainAxisAlignment.spaceBetween,


        children: [


          ClipRRect(

            borderRadius: BorderRadius.circular(12),

            child: Image.asset(

              shoe.imagePath,

              height: 150,

              width: double.infinity,

              fit: BoxFit.cover,

            ),

          ),



          Padding(

            padding: const EdgeInsets.all(8.0),

            child: Text(

              shoe.description,

              style: TextStyle(

                color: Colors.grey[600],

              ),

            ),

          ),




          Padding(

            padding: const EdgeInsets.only(left: 25),

            child: Row(

              mainAxisAlignment: MainAxisAlignment.spaceBetween,


              children: [


                Column(

                  crossAxisAlignment: CrossAxisAlignment.start,


                  children: [


                    Text(

                      shoe.name,

                      style: TextStyle(

                        fontWeight: FontWeight.bold,

                        fontSize: 20,

                      ),

                    ),



                    SizedBox(height: 5),



                    Text(

                      '\$${shoe.price}',

                      style: TextStyle(

                        color: Colors.grey,

                      ),

                    ),


                  ],

                ),





                GestureDetector(

                  onTap: onTap,


                  child: Container(


                    padding: EdgeInsets.all(20),


                    decoration: BoxDecoration(


                      color: Colors.black,


                      borderRadius: BorderRadius.only(

                        topLeft: Radius.circular(12),

                        bottomRight: Radius.circular(12),

                      ),

                    ),



                    child: Icon(

                      Icons.add,

                      color: Colors.white,

                    ),


                  ),

                ),


              ],

            ),

          ),


        ],

      ),

    );

  }

}