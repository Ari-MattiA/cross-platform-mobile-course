Future<String> fetchMessage() async {
  await Future.delayed(Duration(seconds: 2));
  return 'Hello from async Dart!';
}

void main() async {
  print('Loading...');

  var message = await fetchMessage();

  print(message);
}