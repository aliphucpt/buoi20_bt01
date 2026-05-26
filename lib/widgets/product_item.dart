import 'package:flutter/material.dart';

class ProductItem extends StatefulWidget {

  final String name;
  final double price;
  final String image;

  const ProductItem({
    super.key,
    required this.name,
    required this.price,
    required this.image,
  });

  @override
  State<ProductItem> createState() => _ProductItemState();
}

class _ProductItemState extends State<ProductItem> {

  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {

    return Container(

      margin: const EdgeInsets.only(bottom: 16),

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
          )
        ],
      ),

      child: Row(

        children: [

          Container(

            width: 70,
            height: 70,

            decoration: BoxDecoration(
              color: Colors.green.shade100,
              borderRadius: BorderRadius.circular(16),
            ),

            child: Padding(
              padding: const EdgeInsets.all(10),

              child: Image.network(widget.image),
            ),
          ),

          const SizedBox(width: 16),

          Expanded(

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Text(
                  widget.name,

                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "\$${widget.price}",

                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          GestureDetector(

            onTap: () {

              setState(() {
                isFavorite = !isFavorite;
              });
            },

            child: Icon(
              isFavorite
                  ? Icons.favorite
                  : Icons.favorite_border,

              color: isFavorite
                  ? Colors.red
                  : Colors.black54,

              size: 30,
            ),
          )
        ],
      ),
    );
  }
}