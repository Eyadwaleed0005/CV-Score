class AppImage {
  static AppImage? _instance;

  factory AppImage() {
    _instance ??= AppImage._internal();
    return _instance!;
  }

  AppImage._internal();

  String get base => 'assets/images/';
  String get baseAnimation => 'assets/animation/';

  //images
  late final String logo = '${base}logo.png';
  late final String removeBackgroundLogo = '${base}remove_background_logo.png';
  late final String cvImage = '${base}cv_image.png';
  late final String correctOrWrongCv = '${base}correct_or_wrong_cv.png';
  late final String job = '${base}job.png';
  late final String xray = '${base}xray.png';


  
  //animation
  late final String errorAnimation = '${baseAnimation}error_animation.json';
}
