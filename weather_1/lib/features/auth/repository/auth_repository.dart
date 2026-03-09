import '../models/user_model.dart';

class AuthRepository {

  Future<bool> login(UserModel user) async {

    if (user.email == "admin@gmail.com" &&
        user.password == "1234") {
      return true;
    }

    return false;

  }

}