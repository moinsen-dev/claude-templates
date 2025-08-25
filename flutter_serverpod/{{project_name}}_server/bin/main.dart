import 'dart:io';

import 'package:{{project_name}}_server/server.dart';

void main(List<String> args) async {
  // Initialize the server.
  final pod = Serverpod(
    args,
    Protocol(),
    Endpoints(),
  );

  // If we are running the server locally with 'dart bin/main.dart' then we
  // need to set the development flag to true. This enables detailed logging.
  if (args.isEmpty) {
    pod.isDevelopmentModeEnabled = true;
  }

  // Start the server.
  await pod.start();

  // Print a message when the server is running.
  stdout.writeln(
    '{{ProjectName}} Serverpod running on ${pod.getConnectors().first.port}',
  );
  stdout.writeln('Health check: http://localhost:${pod.getConnectors().first.port}/health');
  stdout.writeln('Open Serverpod Insights: http://localhost:${pod.getConnectors().first.port}/');
}