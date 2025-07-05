/// Converts any Exception or error to a clean message string
/// , removing the 'Exception: ' prefix if present.
String exceptionToMessage(Object error) {
  final str = error.toString();
  if (str.startsWith('Exception: ')) {
    return str.replaceFirst('Exception: ', '');
  }
  return str;
}
