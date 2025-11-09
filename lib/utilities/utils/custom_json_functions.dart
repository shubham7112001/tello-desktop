class MyJsonFunction{
    static List<dynamic> toList(String inputString) {

    List<String> elements = inputString.replaceAll('[', '').replaceAll(']', '').split(',');
    List<dynamic> result = elements.map((element) => element.trim()).toList();

    return result;
  }


static dynamic jsondecode(String jsonString) {
  jsonString = jsonString.replaceAll(RegExp(r'\s'), '');

  if (jsonString.startsWith('[') && jsonString.endsWith(']')) {
    List<dynamic> result = [];
    List<String> elements = jsonString.substring(1, jsonString.length - 1).split(',');
    
    for (String element in elements) {
      result.add(_parseElement(element.trim()));
    }

    return result;
  } else if (jsonString.startsWith('{') && jsonString.endsWith('}')) {
    Map<String, dynamic> result = {};
    List<String> pairs = jsonString.substring(1, jsonString.length - 1).split(',');

    for (String pair in pairs) {
      List<String> keyValue = pair.split(':');
      if (keyValue.length == 2) {
        String key = keyValue[0].trim();
        String value = keyValue[1].trim();
        result[key] = _parseElement(value);
      }
    }

    return result;
  } else {
    return _parseElement(jsonString);
  }
}

static dynamic _parseElement(String element) {
  if (element.startsWith('"') && element.endsWith('"')) {
    return element.substring(1, element.length - 1);
  } else if (element == 'true' || element == 'false') {
    return element == 'true';
  } else if (element.contains('.')) {
    return double.parse(element);
  } else {
    return int.parse(element);
  }
}


}