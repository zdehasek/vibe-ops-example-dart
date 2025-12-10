import 'dart:io';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_router/shelf_router.dart';

void main() async {
  final app = Router();

  app.get('/', (Request request) {
    return Response.ok(
      '<h1>Hello from Dart!</h1><p>This is a test deployment.</p>',
      headers: {'Content-Type': 'text/html'},
    );
  });

  app.get('/up', (Request request) {
    return Response.ok('OK');
  });

  final handler = Pipeline().addMiddleware(logRequests()).addHandler(app);

  final server = await shelf_io.serve(
    handler,
    InternetAddress.anyIPv4,
    8080,
  );

  print('Server running on port ${server.port}');
}

