# Week 12 workspace

This branch contains four independent applications:

- `backend1`: Django REST API with JWT endpoints.
- `backend2`: Django OpenID Connect provider.
- `frontend1`: the existing Compass Flutter application, prepared for `backend1`.
- `frontend2`: a basic Flutter OIDC client for `backend2`.

## Run backend1

```powershell
cd backend1
py -m pip install -r requirements.txt
py manage.py migrate
py manage.py runserver 8000
```

JWT endpoints: `POST /api/token/` and `POST /api/token/refresh/`.

## Run backend2

```powershell
cd backend2
py -m pip install -r requirements.txt
py manage.py migrate
py manage.py createsuperuser
py manage.py creatersakey
py manage.py runserver 8001
```

OIDC endpoints are under `/openid/`. Register clients and configure RSA keys in Django admin.

## Run Flutter apps

```powershell
cd frontend1
flutter pub get
flutter run --target lib/main_development.dart

cd ..\frontend2
flutter pub get
flutter run
```# compass_app

The Compass sample application is an app that helps users build and book
itineraries for trips. It’s a robust sample application with many features, routes, and screens. The app communicates
with an HTTP server, has development and production environments, brand-specific styling, and high test coverage. In
these ways and more, it simulates a real-world, feature rich Flutter application.

The code in this application is used for explaining architecture in a Flutter application.

![compass app splash screen](./docs/Global%20—%20Splash.png)
![compass app activities screen](./docs/Legacy%20—%20Activities.png)
![compass app home screen](./docs/Legacy%20—%20Home.png)
![compass app booking screen](./docs/Legacy%20—%20Book.png)

The Compass app was originally [designed and built by the Firebase GenKit team](https://developers.googleblog.com/en/how-firebase-genkit-helped-add-ai-to-our-compass-app/).

## Running the app

This app contains multiple environments.

* Development environment - This environment uses data from a JSON file, which is stored in the `assets` directory, and simulates developing locally.

```bash 
$ cd app
$ flutter run --target lib/main_development.dart
```

- Staging environment - This environment uses an HTTP server to get data, simulating a real app experience. This is a "dummy" server, that has endpoints that simply return fake data. The server can be found in the `compass_app/server` directory. You need to run the server locally before running the Flutter application.

```bash
$ cd server
$ dart run
# => Server listening on port 8080
 
$ cd ../compass_app/app
$ flutter run --target lib/main_staging.dart 
```

## Integration Tests

Integration tests must be run from the `app` directory.

**Integration tests with local data**

```bash
cd app
$ flutter test integration_test/app_local_data_test.dart
```

**Integration tests with background server and remote data**

```bash
cd app
$ flutter test integration_test/app_server_data_test.dart
```

Running the tests together with `flutter test integration_test` will fail.
See: <https://github.com/flutter/flutter/issues/101031>
