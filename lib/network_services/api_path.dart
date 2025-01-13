enum APIPath {
  analyzeCheque,
  getConfigSetting,
  NIFTAuthentication,
  DCPAuthentication,
  NIFTDepositCheque,
}

class ApiPathHelper {
  static String getValue(APIPath path) {
    switch (path) {
      case APIPath.getConfigSetting:
        return "/misc";
      case APIPath.analyzeCheque:
        return "/cheque";
      case APIPath.NIFTAuthentication:
        return "/v1/authenticate";
      case APIPath.DCPAuthentication:
        return "/token";
      case APIPath.NIFTDepositCheque:
        return "/v2/Cheques";
      default:
        return "";
    }
  }
}
