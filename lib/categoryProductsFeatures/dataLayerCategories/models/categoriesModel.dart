import '../../domainCatProducts/categoryEntity/categoryEntity.dart';

class CategoryModel extends CategoryEntity{
  CategoryModel({
    required String name1,
    required String descreption1,
    required double price1,
    required String imgUrl1
  }):super(
      name: name1,
      description: descreption1,
      price: price1,
      imageUrl: imgUrl1
  );
  factory CategoryModel.fromJason(Map<String,dynamic>jason){
    return CategoryModel(name1: jason['name'],
        descreption1: jason['description'],
        price1: jason['price'],
        imgUrl1: jason['imageUrl']
    );
  }
}
