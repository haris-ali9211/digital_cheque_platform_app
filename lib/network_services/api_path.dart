enum APIPath {
  processCheque, analyzeChequeWithGPT }

class ApiPathHelper {
  static String getValue(APIPath path) {
    switch (path) {
      case APIPath.processCheque:
        return "/process-cheque/";
      case APIPath.analyzeChequeWithGPT:
        return "/process-cheque-gpt/";
      default:
        return "";
    }
  }
}
