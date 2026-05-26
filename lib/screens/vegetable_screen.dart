import 'package:flutter/material.dart';
import '../widgets/product_item.dart';

class VegetableScreen extends StatelessWidget {
  const VegetableScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffeef3ff),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        title: const Text(
          "Vegetables",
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
                name: "Carrot",
                price: 10,
                image:
                "https://cdn-icons-png.flaticon.com/512/2909/2909894.png",
              ),

              ProductItem(
                name: "Broccoli",
                price: 12,
                image:
                "https://cdn-icons-png.flaticon.com/512/2346/2346958.png",
              ),

              ProductItem(
                name: "Tomato",
                price: 8,
                image:
                "https://cdn-icons-png.flaticon.com/512/4264/4264743.png",
              ),

              ProductItem(
                name: "Cabbage",
                price: 9,
                image:
                "https://cdn-icons-png.flaticon.com/512/766/766020.png",
              ),

              ProductItem(
                name: "Potato",
                price: 7,
                image:
                "https://cdn-icons-png.flaticon.com/512/1652/1652077.png",
              ),
            ],
          ),
        ),
      ),
    );
  }
}