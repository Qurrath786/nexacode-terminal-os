class TerminalEngine {
  static String run(String code) {
    String lang = LanguageService.getLanguage();
    return '[$lang] > Executing "$code"...\nOutput: Hello from $lang!';
  }
}
