import 'package:flutter/material.dart';

import '../widgets/category_card.dart';

import 'product_screen.dart';
import 'vegetable_screen.dart';
import 'cookie_screen.dart';
import 'meat_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffeef3ff),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Container(

            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                ////////////////////////////////////////////////////
                /// TOP
                ////////////////////////////////////////////////////

                GestureDetector(

                  onTap: () {
                    Navigator.pop(context);
                  },

                  child: Container(

                    padding: const EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: const Icon(Icons.arrow_back),
                  ),
                ),

                const SizedBox(height: 20),

                ////////////////////////////////////////////////////
                /// BALANCE
                ////////////////////////////////////////////////////

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    const Expanded(

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [

                          Text("Your Balance"),

                          SizedBox(height: 5),

                          Text(
                            "\$1,700.00",

                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    CircleAvatar(
                      backgroundColor: Colors.green.shade600,
                      radius: 24,
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                ////////////////////////////////////////////////////
                /// DISCOUNT
                ////////////////////////////////////////////////////

                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: const Text(
                    "Buy Orange 10 Kg\nGet discount 25%",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  "For you",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                ////////////////////////////////////////////////////
                /// CATEGORY
                ////////////////////////////////////////////////////

                Expanded(
                  child: GridView.count(

                    crossAxisCount: 2,

                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,

                    children: [

                      GestureDetector(

                        onTap: () {

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ProductScreen(),
                            ),
                          );
                        },

                        child: const CategoryCard(
                          image:
                          "https://cdn-icons-png.flaticon.com/512/415/415733.png",
                          title: "Fruit",
                        ),
                      ),

                      GestureDetector(

                        onTap: () {

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const VegetableScreen(),
                            ),
                          );
                        },

                        child: const CategoryCard(
                          image:
                          "https://cdn-icons-png.flaticon.com/512/766/766020.png",
                          title: "Vegetable",
                        ),
                      ),

                      GestureDetector(

                        onTap: () {

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const CookieScreen(),
                            ),
                          );
                        },

                        child: const CategoryCard(
                          image:
                          "https://cdn-icons-png.flaticon.com/512/3081/3081967.png",
                          title: "Cookies",
                        ),
                      ),

                      GestureDetector(

                        onTap: () {

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MeatScreen(),
                            ),
                          );
                        },

                        child: const CategoryCard(
                          image:
                          "https://cdn-icons-png.flaticon.com/512/1046/1046751.png",
                          title: "Meat",
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}