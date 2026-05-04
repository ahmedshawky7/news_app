class ImageHelper {
  static const String defaultImage =
      "https://www.shutterstock.com/image-vector/breaking-news-sign-on-globe-600nw-2622724291.jpg";

  static String safeImage(String? url) {
    // 1. null أو empty
    if (url == null || url.isEmpty) {
      return defaultImage;
    }

    // 2. URL فيه http مكرر (مشكلة الـ API)
    if (url.contains('http://') || url.contains('https://')) {
      // لو فيه أكتر من http/https، يبقى URL مشوه
      final httpCount = 'http'.allMatches(url).length;
      if (httpCount > 1) {
        return defaultImage;
      }
    }

    // 3. URLs معروفة إنها بتفشل
    final blockedDomains = [
      'aljazeera',
      'cnn',
      'resize',
      'i-invdn-com.investing.com/news/https', // ←←← المشكلة المحددة
    ];

    for (final domain in blockedDomains) {
      if (url.contains(domain)) {
        return defaultImage;
      }
    }

    // 4. التحقق من صحة الـ URL
    try {
      final uri = Uri.parse(url);
      if (!(uri.isScheme('http') || uri.isScheme('https'))) {
        return defaultImage;
      }
    } catch (e) {
      return defaultImage;
    }

    return url;
  }
}