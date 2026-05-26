import 'package:flutter/material.dart';
import '../widgets/product_item.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffeef3ff),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        title: const Text(
          "Fruit Products",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),

        iconTheme: const IconThemeData(
          color: Colors.black,
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Container(

          padding: const EdgeInsets.all(16),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),

          child: ListView(
            children: const [

              ProductItem(
                name: "Orange",
                price: 15,
                image:
                "https://cdn-icons-png.flaticon.com/512/415/415733.png",
              ),

              ProductItem(
                name: "Apple",
                price: 20,
                image:
                "https://cdn-icons-png.flaticon.com/512/415/415682.png",
              ),

              ProductItem(
                name: "Banana",
                price: 5,
                image:
                "https://cdn-icons-png.flaticon.com/512/2909/2909763.png",
              ),

              ProductItem(
                name: "Mango",
                price: 15,
                image:
                "https://cdn-icons-png.flaticon.com/512/590/590685.png",
              ),

              ProductItem(
                name: "Watermelon",
                price: 18,
                image:
                "https://cdn-icons-png.flaticon.com/512/5582/5582935.png",
              ),
            ],
          ),
        ),
      ),
    );
  }
}