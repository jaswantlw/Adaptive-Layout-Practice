class Responsive {
  static bool isMobile(double width) {
    return width < 600;
  }

  static bool isWide(double width) {
    return width >= 600;
  }
}
