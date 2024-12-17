enum APIPath {
  processCheque,
}

class ApiPathHelper {
  static String getValue(APIPath path) {
    switch (path) {
      case APIPath.processCheque:
        return "/process-cheque/";
      default:
        return "";
    }
  }
}
