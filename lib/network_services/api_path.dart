enum APIPath {
  getUserDetails
}

class ApiPathHelper {
  static String getValue(APIPath path) {
    switch (path) {
      case APIPath.getUserDetails:
        return "/user-details";
      default:
        return "";
    }
  }
}
