const version = '1.0.0';

void main(List<String> arguments) {
  if (arguments.isEmpty) {
    print('Welcome to Dartpedia!');
    print('Try: dart run version');
    return;
  }

  if (arguments[0] == 'version') {
    print('Dartpedia version: $version');
    return;
  }

  if (arguments[0] == 'help') {
    print('Available commands:');
    print('version - show app version');
    print('help - show help');
    return;
  }

  print('Unknown command.');
}