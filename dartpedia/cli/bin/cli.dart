import 'package:command_runner/command_runner.dart';

void main(List<String> arguments) {
  var commandRunner =
      CommandRunner(
        onError: (
          Object error,
        ) {
          if (error is Error) {
            throw error;
          }

          if (error
              is Exception) {
            print(error);
          }
        },
      )
        ..addCommand(
          HelpCommand(),
        );

  commandRunner.run(
    arguments,
  );
}