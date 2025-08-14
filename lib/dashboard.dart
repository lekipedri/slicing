import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final images = [
      "assets/Product1.png",
      "assets/Product2.png",
      "assets/Product3.png",
      "assets/Product4.png"
    ];

    final titles = [
      "Modern Light Clothes",
      "Light Dress Bless",
      "Cool Leather Jacket",
      "Yellow Dress"
    ];

    final categories = ["T-Shirt", "Dress modern", "Jacket", "Dress"];

    final prices = [212.99, 162.99, 199.99, 179.99];

    final icons = [
      Icons.favorite_border,
      Icons.favorite,
      Icons.favorite_border,
      Icons.favorite_border,
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Hello, Welcome 👋",
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Albert Stevano",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 20,
                    backgroundImage: AssetImage("assets/Profile.png"),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Search bar & filter button
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          hintText: "Search clothes...",
                          border: InputBorder.none,
                          prefixIcon: Icon(Icons.search, color: Colors.grey),
                          contentPadding: EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.tune, color: Colors.white),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Category filter
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildCategoryChip(
                        "All Items", Icons.grid_view_rounded, true),
                    _buildCategoryChip("Dress", Icons.woman_sharp, false),
                    _buildCategoryChip(
                        "T-Shirt", Icons.checkroom_outlined, false),
                    _buildCategoryChip("Jeans", Icons.man_4_sharp, false)
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Masonry GridView (Pinterest style)
              MasonryGridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: images.length,
                itemBuilder: (context, index) {
                  return _buildProductCard(
                      imagepath: images[index],
                      title: titles[index],
                      category: categories[index],
                      price: prices[index],
                      icondata: icons[index]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _buildCategoryChip(
      String label, IconData iconData, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: isSelected ? Colors.black : Colors.transparent,
        border: Border.all(
          color: isSelected ? Colors.black : Colors.grey.shade300,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Row(
          children: [
            Icon(
              iconData,
              color: isSelected ? Colors.white : Colors.black,
            ),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildProductCard({
    required String imagepath,
    required String title,
    required String category,
    required double price,
    required IconData icondata,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imagepath,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 12, 12, 12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icondata,
                  size: 18,
                  color: Colors.white,
                  weight: 100,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          category,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              "\$${price.toStringAsFixed(2)}",
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              width: 20,
            ),
            Row(
              children: const [
                Icon(
                  Icons.star,
                  size: 16,
                  color: Colors.amber,
                  weight: 300,
                ),
                SizedBox(width: 4),
                Text(
                  "5.0",
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
