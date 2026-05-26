import 'package:flutter/material.dart';
import '../widgets/product_item.dart';

class MeatScreen extends StatelessWidget {
  const MeatScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffeef3ff),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        title: const Text(
          "Meat",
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

              ////////////////////////////////////////////////////
              /// CHICKEN
              ////////////////////////////////////////////////////

              ProductItem(
                name: "Chicken",
                price: 20,
                image:
                "https://cdn-icons-png.flaticon.com/512/1046/1046769.png",
              ),

              ////////////////////////////////////////////////////
              /// BEEF
              ////////////////////////////////////////////////////

              ProductItem(
                name: "Beef",
                price: 35,
                image:
                "https://cdn-icons-png.flaticon.com/512/2713/2713474.png",
              ),

              ////////////////////////////////////////////////////
              /// FISH
              ////////////////////////////////////////////////////

              ProductItem(
                name: "Fish",
                price: 18,
                image:
                "https://cdn-icons-png.flaticon.com/512/616/616554.png",
              ),

              ////////////////////////////////////////////////////
              /// SHRIMP
              ////////////////////////////////////////////////////

              ProductItem(
                name: "Shrimp",
                price: 25,
                image:
                "https://cdn-icons-png.flaticon.com/512/1993/1993880.png",
              ),

              ////////////////////////////////////////////////////
              /// PORK
              ////////////////////////////////////////////////////

              ProductItem(
                name: "Pork",
                price: 22,
                image:
                "https://cdn-icons-png.flaticon.com/512/1046/1046771.png",
              ),
            ],
          ),
        ),
      ),
    );
  }
}