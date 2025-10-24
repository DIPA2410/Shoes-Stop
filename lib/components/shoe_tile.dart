import 'package:flutter/material.dart';

import '../models/shoe.dart';

class ShoeTile extends StatelessWidget{
  Shoe shoe;
  void Function()? onTap;
  ShoeTile({super.key, required this.shoe, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 25),
      width: 200,
      decoration: BoxDecoration(
        color: Colors.pink[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8.0),
            child: Image.asset(shoe.imagePath,)
        ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(shoe.description,
            style: TextStyle(color: Colors.pink[800]),),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(shoe.name, style: TextStyle(fontWeight: FontWeight.bold,
                    fontSize: 15),),
                    const SizedBox(height: 2,),
                    Text(shoe.price,
                    style: TextStyle(
                      color: Colors.grey[700],
                    ),),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(left: 2.0), // Controls outer padding of the decoration box
                  child: GestureDetector(
                    onTap: onTap,
                    child: Container(
                      padding: EdgeInsets.all(12.0), // Inner padding within the decoration box
                      constraints: BoxConstraints(
                        minWidth: 40,
                        minHeight: 40,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(12),
                          bottomRight: Radius.circular(12),
                        ),
                      ),
                      child: Icon(Icons.add, color: Colors.pink[700]),
                    ),
                  ),
                ),

              ],
            ),
          )
      ]
      ),
    );
  }

}