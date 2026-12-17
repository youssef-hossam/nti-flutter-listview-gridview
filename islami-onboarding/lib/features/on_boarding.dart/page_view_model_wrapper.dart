// PageViewModelWrapper = a model class: it only holds the data of one page
// (title, body, imagePath). Keeping data in a model keeps the UI code clean.

class PageViewModelWrapper {
  String title;
  String body;
  String imagePath;
  PageViewModelWrapper({
    required this.title,
    required this.body,
    required this.imagePath,
  });
}
