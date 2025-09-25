class CategoryModel {
  final String name; // Display ke liye
  final String image; // Icon ya image
  final String apiName; // API ke liye actual category

  CategoryModel({
    required this.name,
    required this.image,
    required this.apiName,
  });
}

final List<CategoryModel> categories = [
  CategoryModel(
    name: "Men",
    image: "assets/man.jpeg",
    apiName: "men's clothing",
  ),
  CategoryModel(
    name: "Women",
    image: "assets/pc2.jpg",
    apiName: "women's clothing",
  ),

  CategoryModel(
    name: "Kids",
    image: "assets/kids.jpeg",
    apiName: "Kid's's clothing",
  ),
  CategoryModel(name: "Jewelry", image: "assets/je.jpeg", apiName: "jewelery"),
  CategoryModel(
    name: "Electronics",
    image: "assets/elec.jpeg",
    apiName: "electronics",
  ),
];
