import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'grocery_items.dart';
import 'cart_model.dart';
import 'cart_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CartPage()),
        ),
        child: const Icon(Icons.shopping_bag, color: Colors.white),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 48),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: Text("Good morning,"),
            ),

            const SizedBox(height: 4),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                "Let's order fresh\nitems for you",
                style: GoogleFonts.notoSerif(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 24),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: Divider(),
            ),

            const SizedBox(height: 24),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                "Fresh Items",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),

            Expanded(
              child: GridView.count(
                padding: const EdgeInsets.all(12),
                crossAxisCount: 2,
                childAspectRatio: 1 / 1.3,
                children: [
                  _buildGroceryTile(context, 0, "Broccoli", "4.00",
                      "lib/product_images/broccoli_ic.png", Colors.green[100]!, Colors.green[800]!),

                  _buildGroceryTile(context, 1, "Banana", "2.50",
                      "lib/product_images/banana_ic.png", Colors.yellow[100]!, Colors.orange[400]!),

                  _buildGroceryTile(context, 2, "Watermelon", "12.80",
                      "lib/product_images/watermelon_ic.png", Colors.red[100]!, Colors.red[800]!),

                  _buildGroceryTile(context, 3, "Milk", "1.00",
                      "lib/product_images/milk_ic.png", Colors.blue[100]!, Colors.blue[800]!),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGroceryTile(BuildContext context, int index, String name, String price, String path, Color bgColor, Color btnColor) {
    return GroceryItemTile(
      itemName: name,
      itemPrice: price,
      imagePath: path,
      color: bgColor,
      buttonColor: btnColor,
      onPressed: () {
        Provider.of<CartModel>(context, listen: false).addItemToCart(index);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("$name added to cart!"),
            duration: const Duration(seconds: 1),
            backgroundColor: Colors.black87,
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
    );
  }
}