import 'package:flutter/material.dart';
import '../widgets/product_item.dart';

class CookieScreen extends StatelessWidget {
  const CookieScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffeef3ff),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        title: const Text(
          "Cookies",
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
                name: "Chocolate Cookie",
                price: 5,
                image:
                "https://cdn-icons-png.flaticon.com/512/1046/1046784.png",
              ),

              ProductItem(
                name: "Donut",
                price: 6,
                image:
                "https://cdn-icons-png.flaticon.com/512/2682/2682446.png",
              ),

              ProductItem(
                name: "Cupcake",
                price: 7,
                image:
                "https://cdn-icons-png.flaticon.com/512/2553/2553691.png",
              ),

              ProductItem(
                name: "Croissant",
                price: 8,
                image:
                "https://cdn-icons-png.flaticon.com/512/3075/3075977.png",
              ),

              ProductItem(
                name: "Biscuit",
                price: 4,
                image:
                "https://cdn-icons-png.flaticon.com/512/1046/1046751.png",
              ),
            ],
          ),
        ),
      ),
    );
  }
}