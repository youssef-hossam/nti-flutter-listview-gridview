// ItemModel = a model class: it describes ONE news category.
// A model groups related data together (title + image) in one object.
// final fields + required named parameters = the object is always created complete and never changes.

class ItemModel {
  final String title;
  final String imagePath;

  ItemModel({required this.title, required this.imagePath});
}
