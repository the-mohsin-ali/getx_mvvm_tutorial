import 'package:getx_mvvm_project/models/login/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserPreferencesViewModel {
  Future<bool> saveUser(UserModel loginResponse) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.setString('token', loginResponse.toString());
    return true;
  }

  Future<UserModel> getUser() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    String? token = sp.getString('token');
    return UserModel(token: token);
  }

  Future<bool> removeUser() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.clear();
    return true;
  }
}
