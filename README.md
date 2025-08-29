# dart-gql-faas

This package provides a Dart object that can communicate with the control
system's "Functions as a Service" API.

## Getting started

Add to your `pubspec.yaml`:

```yaml
dependencies:
  dart_gql_faas:
    git: https://github.com/fermi-ad/dart-gql-faas.git
    ref: main
```

## Usage

Usage can be as simple as follows:

```dart
import 'package:dart_gql_faas/dart_gql_faas.dart';

void main() async {
    final service = FaasService();

    // Use `service`.
}
```

## Additional information

If the GraphQL schema changes, you need to rebuild the supporting files. After
running the build command, it's good to run the formatter over the code so it's
consistent with the rest of the project.

```shell
$ dart run build_runner build --delete-conflicting-outputs
$ dart format lib
```