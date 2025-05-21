class OnboardingModel {
  final String title;
  final String description;
  final String image;
  final bool isSvg;

  OnboardingModel({
    required this.title,
    required this.description,
    required this.image,
    this.isSvg = true,
  });
}
