import 'package:news_app/models/category_model.dart';

List<CategoryModel>getCategory(){
  List<CategoryModel>categoryList=[];
  categoryList.add(CategoryModel(image: "assets/images/business.jpg", categoryName: "Business"));
  categoryList.add(CategoryModel(image: "assets/images/entertainment.jpg", categoryName: "Entertainment"));
  categoryList.add(CategoryModel(image: "assets/images/health.jpg", categoryName: "Health"));
  categoryList.add(CategoryModel(image: "assets/images/general.jpg", categoryName: "General"));
  categoryList.add(CategoryModel(image: "assets/images/sport.jpg", categoryName: "Sports"));
  categoryList.add(CategoryModel(image: "assets/images/science.jpg", categoryName: "Science"));
  return categoryList;
}