enum APIPath {
  processCheque,
  analyzeChequeWithGPT,
  getConfigSetting,
  NIFTAuthentication,
  DCPAuthentication,
  NIFTDepositCheque,
}

class ApiPathHelper {
  static String getValue(APIPath path) {
    switch (path) {
      case APIPath.processCheque:
        return "/process-cheque/";
      case APIPath.getConfigSetting:
        return "/misc";
      case APIPath.analyzeChequeWithGPT:
        return "/process-cheque-gpt/";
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
