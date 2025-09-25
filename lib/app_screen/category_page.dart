import 'dart:convert';
import 'package:e_commerce/widgets/extra_ptodect.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class CategoryPage extends StatefulWidget {
  final String category;

  const CategoryPage({super.key, required this.category});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  List products = [];
  bool isLoading = true;
  String selectedFilter = "";

  @override
  void initState() {
    super.initState();
    fetchCategoryProducts();
  }

  Future<void> fetchCategoryProducts() async {
    final url = "https://fakestoreapi.com/products/category/${widget.category}";
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      setState(() {
        products = json.decode(response.body);
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
      throw Exception("Failed to load products");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const BackButton(), // 🔙 back button
        title: Row(
          children: [
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: widget.category,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                FilterChip(
                  avatar: const Icon(
                    Icons.filter_list,
                    size: 18,
                    color: Colors.black,
                  ),

                  label: const Text("Filter"),
                  selected: selectedFilter == "Filter",
                  onSelected: (value) {
                    setState(() => selectedFilter = "Filter");
                  },
                ),
                FilterChip(
                  avatar: const Icon(
                    Icons.star,
                    size: 18,
                    color: Color.fromRGBO(251, 192, 45, 1),
                  ),

                  label: const Text("Rating 4+"),
                  selected: selectedFilter == "rating",
                  onSelected: (value) {
                    setState(() => selectedFilter = "rating");
                  },
                ),
                const SizedBox(width: 8),
                FilterChip(
                  avatar: const Icon(
                    Icons.money,
                    size: 18,
                    color: Colors.greenAccent,
                  ),

                  label: const Text("Price < \$50"),
                  selected: selectedFilter == "price",
                  onSelected: (value) {
                    setState(() => selectedFilter = "price");
                  },
                ),
                FilterChip(
                  avatar: const Icon(
                    Icons.color_lens,
                    size: 18,
                    color: Colors.blue,
                  ),

                  label: const Text("Color"),
                  selected: selectedFilter == "Color",
                  onSelected: (value) {
                    setState(() => selectedFilter = "Color");
                  },
                ),
                const SizedBox(width: 8),
                FilterChip(
                  avatar: const Icon(
                    Icons.arrow_drop_down,
                    size: 18,
                    color: Colors.black,
                  ),

                  label: const Text("Size: M"),
                  selected: selectedFilter == "size",
                  onSelected: (value) {
                    setState(() => selectedFilter = "size");
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),
          // Row with circular category items
          SizedBox(
            height: 100, // height fix karni hogi warna layout issue aata hai
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: categories.map((extra) {
                  return Container(
                    width: 80,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      children: [
                        // Circular Image
                        ClipOval(
                          child: Image.asset(
                            extra.image,
                            height: 60,
                            width: 60,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 6),
                        // Name
                        Text(
                          extra.name,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          // thoda height fix karni hai
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, // aik row me 2 product
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio:
                              0.65, // height/width ratio adjust karne ke liye
                        ),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 4,
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Product Image
                              Expanded(
                                child: Center(
                                  child: Image.network(
                                    product["image"],
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),

                              // Title
                              Text(
                                product["title"],
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),

                              // Price
                              Text(
                                "\$${product["price"]}",
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Colors.green,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
