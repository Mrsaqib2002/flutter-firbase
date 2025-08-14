          import 'package:favorite_app/Models/favmodel.dart';
          import 'package:favorite_app/Services/flutrservices.dart';
          import 'package:get/get.dart';

          class UserController extends GetxController {
            final FirebaseService _firebaseService = FirebaseService();

            RxList<UserModel> userList = <UserModel>[].obs;

            @override
            void onInit() {
              super.onInit();
              userList.bindStream(_firebaseService.getUsers());
            }

            void addUser(String name, String message, String interest) {
              _firebaseService.addUser(name, message, interest);
            }

            void updateUser(UserModel user) {
              _firebaseService.updateUser(user);
            }

            void deleteUser(String id) {
              _firebaseService.deleteUser(id);
            }
          }
