enum APIPath {
  analyzeChequeWithGPT,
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
      case APIPath.analyzeChequeWithGPT:
        return "/cheque";
      case APIPath.NIFTAuthentication:
        return "/v2/authenticate";
      case APIPath.DCPAuthentication:
        return "/token";
      case APIPath.NIFTDepositCheque:
        return "/v2/Cheques";
      default:
        return "";
    }
  }
}
