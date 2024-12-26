enum APIPath { processCheque, analyzeChequeWithGPT, getConfigSetting }

class ApiPathHelper {
  static String getValue(APIPath path) {
    switch (path) {
      case APIPath.processCheque:
        return "/process-cheque/";
      case APIPath.getConfigSetting:
        return "/get-env/";
      case APIPath.analyzeChequeWithGPT:
        return "/process-cheque-gpt/";
      default:
        return "";
    }
  }
}
