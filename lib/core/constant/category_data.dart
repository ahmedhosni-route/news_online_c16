class CategoryData {
  String id;
  String name;
  String image;
  CategoryData({required this.id , required this.name , required this.image});
  
  
  static List<CategoryData> categories  = [
    CategoryData(id: "general", name: "General", image: "assets/images/general.png"),
    CategoryData(id: "business", name: "Business", image: "assets/images/business.png"),
    CategoryData(id: "entertainment", name: "Entertainment", image: "assets/images/entertainment.png"),
    CategoryData(id: "health", name: "health", image: "assets/images/health.png"),
    CategoryData(id: "sports", name: "Sports", image: "assets/images/sports.png"),
    CategoryData(id: "science", name: "Science", image: "assets/images/science.png"),
    CategoryData(id: "technology", name: "Technology", image: "assets/images/technology.png"),
  ];
}