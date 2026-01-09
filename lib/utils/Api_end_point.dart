// class ApiEndPoint {
//   static final String baseUrl =
//       'http://restapi.adequateshop.com/api/authaccount/registration';

//   static _AuthEndPoints authEndPoints = _AuthEndPoints();
// }

// class _AuthEndPoints {
//   final String registerEmail = 'authaccount/registration';
//   final String loginEmail = 'authaccount/login';
// }

class ApiEndPoint {
  static const String baseUrl = 'http://restapi.adequateshop.com/api/';

  static final AuthEndPoints authEndPoints = AuthEndPoints();
}

class AuthEndPoints {
  final String registerEmail = 'authaccount/registration';
  final String loginEmail = 'authaccount/login';
}
