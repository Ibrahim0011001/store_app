import 'package:flutter/material.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({super.key, required this.imageurl, required this.name, required this.content, required this.price});
final String imageurl;
final String name;
final String content;
final double price;


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
        BoxShadow(
          color: Color.fromARGB(255, 233, 133, 191),
          blurRadius:6,
          offset: Offset(0, 4) 
        )
        ]
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              imageurl,
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 6,),
          Text(
            name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 16,
              color: Colors.deepPurple,
              fontWeight: FontWeight.bold
            ),
          ),
          SizedBox(height: 6,),
         Text(
            content,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              color: Colors.deepPurple,
              fontWeight: FontWeight.bold
            ),
          ),
                    SizedBox(height: 12,),
            Text(
              '\$$price',
               style: TextStyle(
              fontSize: 14,
              color: Color.fromARGB(255, 255, 7, 152),
              fontWeight: FontWeight.w600
            ),
            )
        ],
      ),
    );
  }
}