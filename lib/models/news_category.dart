class NewsCategory {
  String id;
  String nameEn;
  String nameAr;
  String image;

  NewsCategory({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.image,
  });
}
List<NewsCategory> categories = [
  NewsCategory(
    id: "general",
    nameEn: "General",
    nameAr: "عام",
    image: "general.png",
  ),
  NewsCategory(
    id: "business",
    nameEn: "Business",
    nameAr: "أعمال",
    image: "busniess.png",
  ),
  NewsCategory(
    id: "sports",
    nameEn: "Sports",
    nameAr: "رياضة",
    image: "sport.png",
  ),
  NewsCategory(
    id: "technology",
    nameEn: "Technology",
    nameAr: "تكنولوجيا",
    image: "technology.png",
  ),
  NewsCategory(
    id: "entertainment",
    nameEn: "Entertainment",
    nameAr: "ترفيه",
    image: "entertainment.png",
  ),
  NewsCategory(
    id: "health",
    nameEn: "Health",
    nameAr: "صحة",
    image: "helth.png",
  ),
  NewsCategory(
    id: "science",
    nameEn: "Science",
    nameAr: "علوم",
    image: "science.png",
  ),
];