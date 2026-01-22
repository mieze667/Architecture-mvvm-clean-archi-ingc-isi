import 'package:app_mvvm_ingc_isi/models/user_model.dart';
import 'package:app_mvvm_ingc_isi/repositories/user_repository.dart';

class FirestoreUserRepository implements UserRepository {
  @override
  Future<UserModel> deleteUser(int identifiant) {
    // TODO: implement deleteUser
    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> fetchAllUsers() {
    // TODO: implement fetchAllUsers
    // Recuperation des donnees depuis firestore
    throw UnimplementedError();
  }

  @override
  Future<UserModel> fetchuser(int identifiant) {
    // TODO: implement fetchuser
    throw UnimplementedError();
  }

  @override
  Future<UserModel> updateUser(UserModel user) {
    // TODO: implement updateUser
    throw UnimplementedError();
  }

}